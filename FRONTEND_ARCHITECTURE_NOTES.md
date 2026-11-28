# FRONTEND_ARCHITECTURE_NOTES.md
## QuizCreator — Offline Architecture & Data Modeling (Rev 2)

> [!NOTE]
> This document defines the technical architecture for the QuizCreator Flutter application.
> **Rev 2** replaces the relational SQLite/Drift schema with an Isar document store,
> so that the in-memory object shape, the database shape, the `.quiz` manifest JSON,
> and the JSON import schema are all **identical**. No shredding, no joins, no reassembly.

---

## 1. Clean Architecture Layer Map

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_constants.dart
│   │   └── layout_breakpoints.dart
│   ├── errors/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   └── utils/
│       ├── debouncer.dart
│       └── file_utils.dart
│
├── domain/                        # Pure Dart — no Flutter, no packages
│   ├── entities/                  # Immutable value objects (Freezed)
│   │   ├── quiz.dart
│   │   ├── question.dart
│   │   ├── question_content.dart  # Sealed: McqContent | MatchingContent | ...
│   │   ├── media_asset.dart
│   │   ├── student_attempt.dart
│   │   └── student_answer.dart
│   ├── repositories/              # Abstract interfaces
│   │   ├── quiz_repository.dart
│   │   ├── attempt_repository.dart
│   │   └── media_repository.dart
│   └── usecases/
│       ├── quiz/
│       │   ├── get_all_quizzes.dart
│       │   ├── save_quiz.dart
│       │   └── delete_quiz.dart
│       ├── attempt/
│       │   ├── start_attempt.dart
│       │   ├── save_answer.dart
│       │   ├── submit_attempt.dart
│       │   └── grade_attempt.dart
│       └── io/
│           ├── export_quiz_archive.dart
│           ├── import_quiz_archive.dart
│           └── import_json_questions.dart
│
├── data/
│   ├── isar/
│   │   ├── collections/           # Isar @Collection classes
│   │   │   ├── quiz_collection.dart
│   │   │   ├── attempt_collection.dart
│   │   │   └── media_asset_collection.dart
│   │   ├── embedded/              # Isar @Embedded classes
│   │   │   ├── question_embedded.dart
│   │   │   ├── mcq_option_embedded.dart
│   │   │   ├── matching_pair_embedded.dart
│   │   │   ├── matching_distractor_embedded.dart
│   │   │   ├── sequence_item_embedded.dart
│   │   │   ├── hotspot_zone_embedded.dart
│   │   │   └── student_answer_embedded.dart
│   │   └── isar_provider.dart     # Riverpod provider for Isar instance
│   ├── repositories/              # Implements domain interfaces
│   └── services/
│       ├── archive_service.dart
│       ├── json_import_service.dart
│       ├── media_service.dart
│       └── intent_handler_service.dart
│
└── presentation/
    ├── providers/
    ├── screens/
    └── widgets/
```

---

## 2. Why Isar (NoSQL Document Store)

| Concern | Relational (Drift/SQLite) | Document (Isar) |
|---|---|---|
| **Question storage** | Question split across 5 tables | Question is one embedded object |
| **JSON import** | Parse JSON → shred into rows | Parse JSON → deserialize directly |
| **`.quiz` export** | Reconstruct JSON from 5 join queries | Serialize the in-memory object as-is |
| **Read speed** | JOIN across tables | Single document fetch |
| **Schema evolution** | ALTER TABLE migrations | Add nullable fields freely |
| **Flutter integration** | `drift_flutter` bridge | Pure Dart, zero native bindings |

> [!NOTE]
> **Isar** is an embedded NoSQL database written in Rust with a pure-Dart API.
> It supports `@Collection` (top-level documents) and `@Embedded` (nested sub-objects).
> Reads are typically 10–100× faster than SQLite for document-shaped data.
> The `@Index` annotation on key fields preserves query performance.

---

## 3. Document Collections & Shape

### 3.1 The Three Collections

```mermaid
graph TD
    QC["@Collection\nQuizCollection\n(one doc per quiz)"]
    AC["@Collection\nAttemptCollection\n(one doc per student attempt)"]
    MC["@Collection\nMediaAssetCollection\n(one doc per media file)"]

    QC -->|embeds| QE["@Embedded\nQuestionEmbedded\n(list inside quiz)"]
    QE -->|embeds, per type| OPT["@Embedded\nMcqOptionEmbedded\nMatchingPairEmbedded\nSequenceItemEmbedded\nHotspotZoneEmbedded"]
    AC -->|embeds| ANS["@Embedded\nStudentAnswerEmbedded\n(list inside attempt)"]
```

- **`QuizCollection`** — owns the full quiz tree: metadata + all questions + all type-specific content.
- **`AttemptCollection`** — owns a student session: metadata + all per-question answers.
- **`MediaAssetCollection`** — tracks every media file path; separate so orphan detection can query across all quizzes.

### 3.2 `QuizCollection` Document Shape

This is exactly what is stored in Isar **and** what appears in the `.quiz` manifest and the JSON import file — the same shape throughout the entire stack:

```jsonc
// QuizCollection document — same structure in DB, .quiz manifest, and JSON import
{
  "id": 1,                          // Isar auto-increment int ID (internal)
  "uuid": "550e8400-...",           // stable UUID used in cross-device references
  "title": "Chapter 3 Quiz",
  "description": "...",
  "categoryTag": "Biology",
  "timeLimitSeconds": 600,
  "passingScorePercent": 70,
  "shuffleQuestions": false,
  "allowReview": true,
  "status": "ready",                // draft | ready | archived
  "createdAt": 1728000000000,
  "updatedAt": 1728001000000,

  "questions": [                    // List<QuestionEmbedded> — embedded, not a foreign key
    {
      "uuid": "...",
      "orderIndex": 0,
      "type": "mcq",                // mcq | matching | hotspot | sequence
      "bodyText": "What is the capital of France?",
      "bodyMediaUuid": null,
      "points": 1,
      "timeLimitSeconds": null,
      "shuffleOptions": true,
      "feedbackCorrect": "Correct!",
      "feedbackIncorrect": "The answer is Paris.",

      // MCQ — present when type == "mcq", empty list otherwise
      "mcqOptions": [
        { "uuid": "...", "orderIndex": 0, "text": "London", "mediaUuid": null, "isCorrect": false },
        { "uuid": "...", "orderIndex": 1, "text": "Paris",  "mediaUuid": null, "isCorrect": true  },
        { "uuid": "...", "orderIndex": 2, "text": "Berlin", "mediaUuid": null, "isCorrect": false }
      ],

      // Matching — present when type == "matching"
      "matchingPairs": [],
      "matchingDistractors": [],

      // Sequence — present when type == "sequence"
      "sequenceItems": [],

      // Hotspot — present when type == "hotspot"
      "hotspotZones": []
    },
    {
      "uuid": "...",
      "orderIndex": 1,
      "type": "matching",
      "bodyText": "Match each country to its capital:",
      "bodyMediaUuid": null,
      "points": 2,
      "timeLimitSeconds": null,
      "shuffleOptions": false,
      "feedbackCorrect": null,
      "feedbackIncorrect": null,
      "mcqOptions": [],
      "matchingPairs": [
        { "uuid": "...", "orderIndex": 0, "promptText": "France", "promptMediaUuid": null,
          "responseText": "Paris", "responseMediaUuid": null },
        { "uuid": "...", "orderIndex": 1, "promptText": "UK", "promptMediaUuid": null,
          "responseText": "London", "responseMediaUuid": null }
      ],
      "matchingDistractors": [
        { "uuid": "...", "text": "Berlin", "mediaUuid": null }
      ],
      "sequenceItems": [],
      "hotspotZones": []
    }
  ]
}
```

> [!IMPORTANT]
> Unused type-specific lists (e.g. `mcqOptions` on a `matching` question) are stored as empty lists.
> This keeps the document shape **uniform** — no missing keys, no null-checks on list presence.
> The type discriminator field (`type`) drives all rendering and grading logic.

### 3.3 `AttemptCollection` Document Shape

```jsonc
{
  "id": 1,
  "uuid": "...",
  "quizUuid": "550e8400-...",
  "studentName": "Jane Smith",
  "status": "submitted",            // in_progress | submitted
  "scorePoints": 9,
  "maxPoints": 12,
  "startedAt": 1728001000000,
  "submittedAt": 1728001800000,
  "durationSeconds": 800,

  "answers": [                      // List<StudentAnswerEmbedded>
    {
      "questionUuid": "...",
      "isCorrect": true,
      "pointsAwarded": 1,
      "answeredAt": 1728001200000,

      // MCQ answer
      "selectedOptionUuids": ["opt-uuid-1"],

      // Matching answer
      "matchedPairs": [],           // [{ "promptUuid": "...", "responseUuid": "..." }]

      // Hotspot answer
      "tapXPercent": null,
      "tapYPercent": null,

      // Sequence answer
      "orderedItemUuids": []
    }
  ]
}
```

### 3.4 `MediaAssetCollection` Document Shape

```jsonc
{
  "id": 1,
  "uuid": "...",
  "quizUuid": "550e8400-...",
  "localPath": "/data/data/com.quizcreator/files/media/quiz-uuid/media-uuid.jpg",
  "mimeType": "image/jpeg",
  "fileSizeBytes": 204800,
  "isOrphaned": false,
  "createdAt": 1728000000000
}
```

Kept as a **separate collection** (not embedded in quiz) so that a single Isar query can find all orphaned media across all quizzes without loading every quiz document.

---

## 4. Isar Schema Annotations (Conceptual)

```dart
// Conceptual — actual Dart code written in Phase 5

@collection
class QuizCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  @Index()
  late String title;

  @Index()
  late String status;          // indexed for "show only ready quizzes" filter

  late int updatedAt;          // indexed for sort-by-recent

  late List<QuestionEmbedded> questions;
  // ... other fields
}

@embedded
class QuestionEmbedded {
  late String uuid;
  late String type;            // discriminator
  late int orderIndex;
  late String bodyText;
  // ...
  late List<McqOptionEmbedded>        mcqOptions;
  late List<MatchingPairEmbedded>     matchingPairs;
  late List<MatchingDistractorEmbedded> matchingDistractors;
  late List<SequenceItemEmbedded>     sequenceItems;
  late List<HotspotZoneEmbedded>      hotspotZones;
}

@embedded
class McqOptionEmbedded {
  late String uuid;
  late int orderIndex;
  late String text;
  String? mediaUuid;
  late bool isCorrect;
}

// HotspotZoneEmbedded stores percentage coords (0.0–1.0)
@embedded
class HotspotZoneEmbedded {
  late String uuid;
  late String label;
  late double xPercent;
  late double yPercent;
  late double widthPercent;
  late double heightPercent;
  late bool isCorrect;
}
```

---

## 5. JSON ↔ Database Isomorphism

This is the core benefit. The same serialization code serves **three purposes**:

```mermaid
flowchart LR
    A["QuizCollection\nobject in Isar"] -->|jsonEncode| B["manifest.json\ninside .quiz archive"]
    C["import.json\nfrom teacher"] -->|jsonDecode + validate| A
    B -->|jsonDecode| A
```

- **Export:** `jsonEncode(quiz.toJson())` → write to `manifest.json` inside ZIP. Done.
- **Import from `.quiz`:** Read `manifest.json` → `QuizCollection.fromJson(json)` → `isar.writeTxn(() => isar.quizCollections.put(quiz))`. Done.
- **Import from JSON file:** Validate → `QuizCollection.fromJson(json)` → same write path. Done.

No custom mapping layer. No shredding. No reconstruction queries.

---

## 6. State Management — Riverpod Provider Architecture

> **Packages:** `flutter_riverpod` + `riverpod_annotation` (code-gen)
> **Pattern:** `AsyncNotifier` for async streams, `Notifier` for state machines

### 6.1 Provider Dependency Tree

```mermaid
graph TD
    ISAR["isarProvider\nProvider<Isar> singleton"]

    ISAR --> QRepo["quizRepositoryProvider\nIsarQuizRepository"]
    ISAR --> ARepo["attemptRepositoryProvider\nIsarAttemptRepository"]
    ISAR --> MRepo["mediaRepositoryProvider\nIsarMediaRepository"]

    QRepo --> QL["quizListProvider\nStreamNotifier<List<QuizCollection>>\n(Isar watch stream — auto-reactive)"]
    QRepo --> AQ["activeQuizProvider\nNotifier<QuizCollection?>"]

    AQ --> QnL["questionListProvider\nderived from activeQuiz.questions\n(no separate DB call needed)"]
    QnL --> AQn["activeQuestionProvider\nNotifier<QuestionEmbedded?>"]
    AQn --> AS["autosaveProvider\nNotifier<AutosaveState>"]

    ARepo --> SAP["studentAttemptProvider\nAsyncNotifier<AttemptCollection?>"]
    SAP --> GP["gradingProvider\nFutureProvider<GradeResult>"]

    MRepo --> MP["mediaPickerProvider\nNotifier<MediaPickerState>"]

    QL --> LibScreen["QuizLibraryScreen"]
    AQ --> EditorScreen["QuizEditorScreen"]
    AQn --> EditorCanvas["EditorCanvas (per type)"]
    AS --> SaveIndicator["SaveIndicatorWidget"]
    SAP --> PlayerScreen["AssessmentPlayerScreen"]
    GP --> ResultsScreen["ResultsScreen"]
```

> [!NOTE]
> Because questions are **embedded inside the quiz document**, `questionListProvider` is a
> **derived/computed provider** — it simply reads `activeQuiz.questions` and sorts by
> `orderIndex`. No separate database call, no round-trip. This makes the editor feel instant.

### 6.2 Isar Watch Streams → Reactive UI

Isar supports `watchObject()` and `watchLazy()` on collections. The `quizListProvider` is a `StreamNotifier` that wraps Isar's native watch stream — any write to a `QuizCollection` document automatically pushes a new list to the UI. No manual `invalidate()` calls needed for list refreshes.

```dart
// Conceptual
Stream<List<QuizCollection>> watchAllQuizzes() {
  return isar.quizCollections
    .where()
    .sortByUpdatedAtDesc()
    .watch(fireImmediately: true);
}
```

### 6.3 Autosave State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle

    Idle --> Dirty : user edits a field
    Dirty --> Dirty : another edit within 2s (debounce resets)
    Dirty --> Saving : 2s debounce fires
    Saving --> Saved : isar.writeTxn succeeds
    Saving --> Error : write fails
    Saved --> Idle : 3s display timeout
    Error --> Dirty : user edits / retries
    Idle --> ForceSaving : app lifecycle → paused
    ForceSaving --> Saved : synchronous write completes
```

**How autosave works with embedded documents:**
Since questions are embedded in the quiz document, saving any question change means writing the **entire quiz document** back to Isar. This sounds heavy but is extremely fast in practice — Isar handles the full document write in microseconds, and the quiz document is typically < 50 KB.

---

## 7. `.quiz` Archive Format

### 7.1 Structure

```
chapter_3_quiz.quiz  (ZIP)
├── meta.json            ← format version, app version, export timestamp
├── manifest.json        ← QuizCollection document (identical to DB shape)
└── media/
    ├── <media-uuid>.jpg
    ├── <media-uuid>.mp3
    └── <media-uuid>.png
```

### 7.2 `meta.json`

```json
{
  "formatVersion": 1,
  "appVersion": "1.0.0",
  "exportedAt": "2026-10-15T21:00:00Z",
  "classroomName": "Mrs. Adeyemi Room 4B"
}
```

### 7.3 `manifest.json`

This is **the serialized `QuizCollection` object** — the exact same JSON shape as shown in §3.2. No transformation needed.

### 7.4 Export Algorithm

```
ExportQuizArchive(quizUuid):
  1. Load QuizCollection from Isar by uuid
  2. Collect all mediaUuid references from all questions
  3. Open in-memory ZIP buffer
  4. Write meta.json
  5. Write quiz.toJson() → manifest.json
  6. For each referenced media uuid:
       load MediaAssetCollection → copy file → ZIP /media/<uuid>.<ext>
  7. Finalize ZIP → save to cache dir as <title>.quiz
  8. Open Android share sheet
```

### 7.5 Import Algorithm

```
ImportQuizArchive(fileUri):
  1. Open ZIP from fileUri
  2. Parse meta.json → check formatVersion compatibility
  3. Parse manifest.json → QuizCollection.fromJson(json)
  4. Check if quiz.uuid already exists in Isar
     → conflict dialog (Replace / Keep Both / Cancel)
     → "Keep Both": generate new UUID for all IDs in the tree
  5. Extract /media/* files → copy to app media dir
  6. Update localPath in each MediaAssetCollection entry
  7. isar.writeTxn() → put quiz + media assets
  8. Isar watch stream fires → QuizLibrary auto-updates
```

---

## 8. JSON Bulk Import Pipeline

### 8.1 JSON Import Schema

The import JSON schema is a **subset** of the full `QuizCollection` shape — quiz-level settings are optional (defaults applied), and question fields follow the same structure. This means the same `QuizCollection.fromJson()` deserializer handles both the `.quiz` manifest and the teacher's hand-crafted import file, with a thin validation wrapper.

```json
{
  "quiz": {
    "title": "Chapter 3 Quiz",
    "timeLimitSeconds": 600,
    "passingScorePercent": 70
  },
  "questions": [
    {
      "type": "mcq",
      "bodyText": "What is the capital of France?",
      "points": 1,
      "shuffleOptions": true,
      "mcqOptions": [
        { "text": "London", "isCorrect": false },
        { "text": "Paris",  "isCorrect": true  },
        { "text": "Berlin", "isCorrect": false }
      ],
      "feedbackCorrect": "Correct!",
      "feedbackIncorrect": "The answer is Paris."
    },
    {
      "type": "sequence",
      "bodyText": "Put these events in chronological order:",
      "points": 2,
      "sequenceItems": [
        { "text": "WWI begins" },
        { "text": "WWII begins" },
        { "text": "Moon landing" },
        { "text": "Fall of Berlin Wall" }
      ]
    },
    {
      "type": "matching",
      "bodyText": "Match each country to its capital:",
      "points": 2,
      "matchingPairs": [
        { "promptText": "France", "responseText": "Paris"  },
        { "promptText": "UK",     "responseText": "London" }
      ],
      "matchingDistractors": [
        { "text": "Berlin" },
        { "text": "Tokyo"  }
      ]
    }
  ]
}
```

**On import, the service auto-generates** all missing `uuid` and `orderIndex` fields before writing to Isar.

### 8.2 Two-Pass Validation

**Pass 1 — Structural** (required fields, enum values):
- `questions[n].type` must be `mcq | matching | sequence` (hotspot excluded — needs image)
- `questions[n].bodyText` required, non-empty
- `mcqOptions` min 2 items for MCQ
- `sequenceItems` min 2 items for sequence
- `matchingPairs` min 1 pair for matching

**Pass 2 — Semantic:**
- MCQ must have ≥ 1 option with `isCorrect: true`
- No duplicate option texts within the same MCQ
- No duplicate prompt texts within the same matching question

### 8.3 Import Service Contract

```dart
// Conceptual
class JsonImportResult {
  final QuizMeta quizMeta;
  final List<QuestionEmbedded> validQuestions;
  final List<ImportError> errors;
  bool get hasErrors => errors.isNotEmpty;
}

class ImportError {
  final int questionIndex;
  final String fieldPath;   // e.g. "mcqOptions[2].isCorrect"
  final String message;
}
```

---

## 9. Android Intent Handling

### 9.1 Registration in `AndroidManifest.xml`

```xml
<intent-filter>
    <action android:name="android.intent.action.VIEW" />
    <category android:name="android.intent.category.DEFAULT" />
    <data android:mimeType="application/x-quizcreator" />
</intent-filter>
<intent-filter>
    <action android:name="android.intent.action.VIEW" />
    <category android:name="android.intent.category.DEFAULT" />
    <data android:scheme="content" android:pathPattern=".*\\.quiz" />
</intent-filter>
```

### 9.2 Intent Flow

```mermaid
sequenceDiagram
    participant Files as Files / WhatsApp
    participant Android as Android OS
    participant Main as MainActivity
    participant Handler as IntentHandlerService
    participant UI as QuizCreator UI

    Files->>Android: Tap .quiz file
    Android->>Main: ACTION_VIEW intent + content URI
    Main->>Handler: handleIncomingUri(uri)
    Handler->>Handler: Copy to app cache (resolve content URI)
    Handler->>UI: Emit ImportPendingState
    UI->>UI: Show ImportConfirmDialog
    UI->>Handler: onConfirm()
    Handler->>Handler: ImportQuizArchive algorithm
    Handler->>UI: Isar watch fires → QuizLibrary refreshes
```

- **Cold start:** Checked in `GoRouter` redirect — if `ImportPendingState` is set, route to import dialog before main screen.
- **Hot start:** `onNewIntent` emits to a `StreamController`; a root listener shows a dialog over current screen.
- **Downloads scan:** On author session start, scan `Environment.DIRECTORY_DOWNLOADS` for `.quiz` files; track seen filenames in `SharedPreferences`.

---

## 10. Media Management

### 10.1 Directory Structure

```
/data/data/<package>/files/
└── media/
    └── <quiz-uuid>/
        ├── <media-uuid>.jpg
        ├── <media-uuid>.mp3
        └── <media-uuid>.png
```

### 10.2 Media Lifecycle

```mermaid
flowchart TD
    A["User picks / captures media"] --> B["MediaService.ingest(sourceUri, quizUuid)"]
    B --> C["Copy to app private media dir"]
    C --> D["Write MediaAssetCollection to Isar\n(isOrphaned = false)"]
    D --> E["Return mediaUuid\nStore in question embedded object"]

    F["User deletes question or option"] --> G["Quiz document saved without that mediaUuid"]
    G --> H["Orphan detector: query MediaAssets\nwhose uuid not found in any quiz doc"]
    H --> I["Mark isOrphaned = true"]
    I --> J["GC pass: delete file + Isar doc"]
```

### 10.3 Orphan Detection Query

Because `mediaUuid` references live inside embedded objects (not as foreign keys), orphan detection uses an **application-level scan** rather than a database constraint:

```
OrphanDetector.run():
  1. Load all MediaAssetCollection uuids from Isar
  2. Load all QuizCollection documents from Isar
  3. Walk every question → every option/pair/zone → collect all referenced mediaUuids
  4. Diff: orphaned = all_asset_uuids - referenced_uuids
  5. Mark orphaned assets isOrphaned = true in Isar
  6. GC: for each orphaned asset → delete file → delete Isar doc
```

GC runs on app foreground (if last run > 24h ago) and before every `.quiz` export.

---

## 11. Grading Engine (Pure Dart, No Side Effects)

| Question Type | Correct Condition |
|---|---|
| **MCQ (single)** | `selectedOptionUuids` contains exactly the one `isCorrect` option uuid |
| **MCQ (multi)** | `selectedOptionUuids` exactly equals the set of all `isCorrect` option uuids |
| **Matching** | Every `matchedPair` maps to the correct `promptUuid → responseUuid` from the question |
| **Hotspot** | `(tapXPercent, tapYPercent)` falls within at least one `isCorrect` zone rect |
| **Sequence** | `orderedItemUuids` exactly matches `sequenceItems` sorted by `correctOrderIndex` |

Score: `earned / max * 100 >= passingScorePercent → passed`

---

## 12. Package Dependency Plan (Revised)

| Package | Purpose |
|---|---|
| `isar` + `isar_flutter_libs` | NoSQL document database |
| `isar_generator` | Code generation for `@Collection` / `@Embedded` |
| `flutter_riverpod` + `riverpod_annotation` | State management |
| `freezed` + `json_serializable` | Immutable domain entities + JSON |
| `go_router` | Declarative routing |
| `flutter_adaptive_scaffold` | Responsive NavigationRail / Drawer |
| `archive` | ZIP read/write for `.quiz` archives |
| `file_picker` | System file picker |
| `image_picker` | Camera / gallery |
| `record` | Audio recording (question prompts) |
| `just_audio` | Audio playback in student mode |
| `path_provider` | App directory paths |
| `share_plus` | Android share sheet for export |
| `permission_handler` | Camera / storage permissions |
| `wakelock_plus` | Screen-on in kiosk mode |
| `uuid` | UUID generation |
| `shared_preferences` | Lightweight prefs (PIN, seen-files list) |
| `build_runner` | Code generation runner |

---

## 13. Routing Architecture (`go_router`)

```
/                           → ModeSelectionScreen
/setup                      → FirstRunSetupScreen
/author                     → AuthorShell (adaptive scaffold)
  /author/library           → QuizLibraryScreen
  /author/editor/:quizUuid  → QuizEditorScreen (adaptive: split-pane or single-column)
  /author/reports           → ReportsScreen
  /author/settings          → SettingsScreen
/import                     → ImportConfirmDialog (triggered by intent or download scan)
/kiosk                      → KioskEntryScreen
  /kiosk/player/:quizUuid/:attemptUuid  → AssessmentPlayerScreen
  /kiosk/results/:attemptUuid           → ResultsScreen
  /kiosk/review/:attemptUuid            → AnswerReviewScreen
```

All `/author` routes guarded by a PIN-check redirect.

---

*End of FRONTEND_ARCHITECTURE_NOTES.md — Phase 2 (Rev 2)*
*Awaiting author review and approval before proceeding to Phase 3.*
