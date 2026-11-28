# AGENTS.md
## QuizCreator — Standing Agent Instructions & Project Constitution

> [!IMPORTANT]
> This file is the **single source of truth** for all code generation in this project.
> Every rule here was established through the Phase 1–3 planning pipeline and is
> **non-negotiable** unless the user explicitly overrides a rule in a new prompt.
> Read this file at the start of every coding session before writing a single line of Dart.

---

## 0. Reference Documents

Always consult these files before making any architectural, design, or behavioural decision:

| File | When to Read |
|---|---|
| [`FRONTEND_USAGE_NOTES.md`](./FRONTEND_USAGE_NOTES.md) | Confirming a feature's expected behaviour, flow, or UX |
| [`FRONTEND_ARCHITECTURE_NOTES.md`](./FRONTEND_ARCHITECTURE_NOTES.md) | Choosing a package, designing a class, planning a data flow |
| [`FRONTEND_DESIGN_NOTES.md`](./FRONTEND_DESIGN_NOTES.md) | Implementing any widget — colours, spacing, fonts, motion |

---

## 1. Project Identity

| Property | Value |
|---|---|
| **App name** | QuizCreator |
| **Package ID** | `com.quizcreator.app` |
| **Primary platform** | Android (min SDK 24, target SDK 34) |
| **Secondary platform** | Windows desktop (scaffolded, not actively tested in v1) |
| **Primary test device** | Xiaomi Redmi 15C (~450 dp logical width, 720×1600 px, HD+) |
| **Flutter channel** | `stable` |
| **Dart SDK** | `>=3.3.0 <4.0.0` |
| **State management** | Riverpod only (`flutter_riverpod` + `riverpod_annotation`) |
| **Database** | Isar (`isar` + `isar_flutter_libs` + `isar_generator`) |
| **Routing** | `go_router` |
| **Code generation** | `build_runner` (Isar, Riverpod, Freezed, json_serializable) |

---

## 2. Clean Architecture Rules

### 2.1 Layer Boundaries — Hard Rules

```
domain/  ←  data/  ←  presentation/
```

| Layer | Allowed Dependencies | Forbidden Dependencies |
|---|---|---|
| `domain/` | Pure Dart, `freezed`, `equatable` | Flutter, Isar, Riverpod, `dart:io` |
| `data/` | `domain/`, Isar, `dart:io`, `archive`, services | Flutter widgets, Riverpod providers |
| `presentation/` | `domain/` entities, Riverpod providers | Isar directly, `data/` repositories directly |

> [!CAUTION]
> **Never import `isar` inside `domain/` or `presentation/`.**
> Widgets must never call `isar.writeTxn()` or any Isar API directly.
> All database access goes through the repository interface defined in `domain/repositories/`.

### 2.2 Repository Pattern

- Every data operation is declared as an abstract method in `domain/repositories/`.
- The implementation lives in `data/repositories/` and is injected via Riverpod.
- Presentation layer only calls **use cases** from `domain/usecases/` — never repositories directly.

### 2.3 Entity Immutability

- All domain entities use `@freezed` — they are **immutable value objects**.
- Never mutate an entity in place. Always call `.copyWith(...)` to produce a new instance.
- `QuestionEmbedded` and all embedded Isar objects are **separate classes** from their domain entity counterparts — the Isar layer has its own models; mappers convert between layers.

### 2.4 Use Case Single Responsibility

- Each use case class has exactly **one public `call()` method**.
- Use cases are pure functions of their inputs — no side effects beyond what the repository does.
- Use cases return `Either<Failure, T>` (using the `fpdart` package) — never throw exceptions across layer boundaries.

---

## 3. Offline-First Rules — Absolute Constraints

> [!CAUTION]
> These rules are the **core product guarantee**. Violating them makes the app fundamentally broken for its target use case.

### 3.1 No Network Calls — Ever (v1)

- **Zero** `http`, `dio`, `http_client`, or any network package is permitted in v1.
- No `NetworkImage`, `Image.network()`, `CachedNetworkImage`, or any URL-based image widget.
- No `firebase_*`, `supabase_*`, `amplify_*`, or any cloud SDK.
- If you find yourself writing a URL string that starts with `http`, stop and re-read this file.

### 3.2 Media Storage — Local Paths Only

- Every media reference stored in Isar is an **absolute local file path** on the device.
- All media is copied into the app's private directory via `MediaService.ingest()` before its path is stored.
- Use `Image.file(File(localPath))` — never `Image.network(url)`.
- Use `AssetEntityImage` or `file_picker` result paths — never store the original picker URI directly (it may become invalid after the picker session).

### 3.3 The `.quiz` Archive Is the Only Data Transfer Mechanism (v1)

- Quizzes travel between devices **only** via `.quiz` ZIP archives or JSON import files.
- No cloud sync, no QR code quiz transfer, no Bluetooth direct sync in v1.
- Export always uses the Android share sheet (`share_plus`) — the app does not manage transfer itself.

### 3.4 Autosave Is Non-Negotiable

- **Author mode:** Every edit triggers a 2-second debounced autosave to Isar. No "Save" button exists.
- **Student mode:** Every answer change is written to Isar **immediately** (no debounce). This protects against power loss mid-assessment.
- On `AppLifecycleState.paused` / `inactive`, a **synchronous** Isar write fires immediately — do not wait for the debounce timer.

---

## 4. Isar (NoSQL) Rules

### 4.1 Document Shape Isomorphism

The Isar document shape, the `.quiz` `manifest.json` shape, and the JSON import schema are **identical**. This is a core architectural decision. Do not introduce a separate DTO or serialization model between them — use the Isar collection's `.toJson()` / `.fromJson()` directly.

### 4.2 Collection vs. Embedded

| Use `@collection` when | Use `@embedded` when |
|---|---|
| The object is queried directly (e.g. find all quizzes) | The object only exists inside a parent document |
| The object is referenced by UUID from another collection | The object has no independent lifecycle |

Current collections: `QuizCollection`, `AttemptCollection`, `MediaAssetCollection`.
Everything else (questions, options, pairs, zones, answers) is `@embedded`.

### 4.3 UUID Strategy

- All cross-document references use **`String` UUIDs** (generated by the `uuid` package, v4).
- Isar's `Id id = Isar.autoIncrement` is used for internal Isar-only lookups (never exposed to the UI or serialized to JSON).
- The `uuid` field on `QuizCollection` is the **stable public identifier** used in routes, archive manifests, and answer documents.

### 4.4 Write Transactions

- All Isar writes (including autosave) happen inside `isar.writeTxn()`.
- Never call `isar.writeTxnSync()` except on `AppLifecycleState.paused` (synchronous lifecycle save only).
- Batch related writes into a **single transaction** — do not open multiple transactions for one logical operation.

### 4.5 Queries

- Use Isar's type-safe query builder — never raw query strings.
- Prefer `watchObject()` / `watch()` for reactive UI — wrap in `StreamNotifier` providers.
- For one-time reads, use `findFirst()` / `findAll()` inside a `FutureProvider` or `AsyncNotifier`.

---

## 5. Riverpod Rules

### 5.1 Provider Hierarchy — No Shortcuts

Providers must respect the dependency hierarchy established in `FRONTEND_ARCHITECTURE_NOTES.md §4`:

```
isarProvider → repositoryProvider → notifierProvider → widget
```

- Widgets consume providers — they never call use cases directly.
- Use cases are called inside `Notifier` / `AsyncNotifier` action methods.
- No `ChangeNotifier`, no `setState` for business logic, no `BLoC`.

### 5.2 Provider Scoping

- **Global providers** (e.g. `isarProvider`, `quizListProvider`): declared at the app root, available everywhere.
- **Scoped providers** (e.g. `activeQuizProvider`, `activeQuestionProvider`): use `ProviderScope.overrides` to scope to a route or widget subtree. Never use a global mutable singleton for the "currently editing" state.
- **Family providers** (e.g. `questionListProvider(quizUuid)`): use `.family` modifier for parameterized access.

### 5.3 Code Generation

- All providers use `@riverpod` annotation (code-gen style) — not the manual `StateNotifierProvider` syntax.
- Run `dart run build_runner build --delete-conflicting-outputs` after any provider annotation change.
- Generated files (`*.g.dart`) are **committed to the repository** — do not `.gitignore` them.

### 5.4 Error Handling in Providers

- `AsyncNotifier` exposes errors via `AsyncValue.error` — never swallow exceptions silently.
- Map Isar / IO exceptions to typed `Failure` objects (from `domain/errors/failures.dart`) before surfacing to the UI.
- The UI watches `AsyncValue` and handles `.loading`, `.data`, and `.error` states explicitly — no unhandled `when` branches.

---

## 6. Responsive Layout Rules

### 6.1 Breakpoint Constants — Use These, Nothing Else

```dart
// core/constants/layout_breakpoints.dart
class Breakpoints {
  static const double compact  = 0;    // < 600 dp
  static const double medium   = 600;  // 600–840 dp
  static const double expanded = 840;  // > 840 dp
}
```

Never hardcode a pixel/dp number for a layout decision in a widget. Always reference `Breakpoints.*`.

### 6.2 Adaptive Scaffold — Do Not Branch in Leaf Widgets

- The **adaptive scaffold** (`flutter_adaptive_scaffold`) handles navigation component switching.
- Leaf widgets (question editors, option rows, cards) must **not** contain `if (width < 600)` branches.
- Leaf widgets receive their data and constraints from their parent. Responsive logic lives in the scaffold / screen level only.

### 6.3 Compact (Phone) — Special Rules

- No horizontal scrolling anywhere on compact screens.
- The question list sidebar is replaced by a `DraggableScrollableSheet` or `Drawer` on compact.
- Matching questions use **tap-to-select + tap-to-assign** on compact — NOT physical drag (see `FRONTEND_DESIGN_NOTES.md §6.4`).
- All content must be visible and usable in portrait orientation without rotation.

---

## 7. Design System Rules

### 7.1 Theme Usage

- Two `ThemeData` objects exist: `authorTheme` and `kioskTheme`. They are defined in `core/theme/`.
- The `kioskTheme` is applied by wrapping the `KioskShell` widget with `Theme(data: kioskTheme, child: ...)`.
- **Never** reference a hex colour directly in a widget. Always use `Theme.of(context).colorScheme.*` tokens.
- **Never** reference a numeric font size directly. Always use `Theme.of(context).textTheme.*` roles.

### 7.2 Spacing

Use only values from the spacing scale defined in `FRONTEND_DESIGN_NOTES.md §5.2` (`space4`, `space8`, `space16`, etc.) via constants in `core/constants/app_spacing.dart`. No raw `SizedBox(height: 13)` magic numbers.

### 7.3 Touch Targets

- **Minimum 48×48 dp** for all interactive elements — enforced.
- **Minimum 56 dp height** for all kiosk-mode interactive elements.
- Use `Material` + `InkWell` for all custom tappable surfaces (not raw `GestureDetector`) to preserve ripple feedback.

### 7.4 Icons

Use `material_symbols_icons` package exclusively. No `Icons.*` (old icon set). Outlined variant by default; filled variant for active/selected state. Always pair icon-only buttons with a `Tooltip`.

### 7.5 Motion

Use M3 motion tokens from `FRONTEND_DESIGN_NOTES.md §8`. No `Duration(milliseconds: 250)` magic numbers — use named constants in `core/constants/app_motion.dart`.

---

## 8. Code Quality Gates

### 8.1 Before Presenting Any Generated Code

Run these commands in order. **Do not present code that fails any of these steps:**

```bash
# Step 1 — Re-generate all code-gen outputs
dart run build_runner build --delete-conflicting-outputs

# Step 2 — Static analysis (zero warnings policy)
dart analyze

# Step 3 — Format
dart format lib/ test/

# Step 4 — Tests (if tests exist for the changed component)
flutter test
```

> [!WARNING]
> If `dart analyze` produces **any** warning or error — even in an unrelated file — fix it before presenting the code. Do not present code with `// ignore:` suppressions unless the suppression has an explicit justification comment.

### 8.2 Naming Conventions

| Artifact | Convention | Example |
|---|---|---|
| Files | `snake_case.dart` | `quiz_editor_screen.dart` |
| Classes | `PascalCase` | `QuizEditorScreen` |
| Providers | `camelCase` + `Provider` suffix | `activeQuizProvider` |
| Isar collections | `PascalCase` + `Collection` suffix | `QuizCollection` |
| Isar embedded | `PascalCase` + `Embedded` suffix | `QuestionEmbedded` |
| Domain entities | `PascalCase`, no suffix | `Quiz`, `Question` |
| Use cases | `PascalCase`, verb phrase | `SaveQuestion`, `SubmitAttempt` |
| Constants files | `snake_case_constants.dart` | `layout_breakpoints.dart` |
| Test files | mirror `lib/` structure | `test/domain/usecases/save_question_test.dart` |

### 8.3 Comment Policy

- **Public API (classes, methods, providers):** Always include a `///` doc comment.
- **Complex business logic:** Inline `//` comment explaining *why*, not *what*.
- **TODO / FIXME:** Format as `// TODO(username): description` — never left uncommitted.
- **No dead code:** Remove commented-out code before presenting. Use version control for history.

---

## 9. Security & Privacy Rules

- The teacher PIN is stored in `SharedPreferences` as a **SHA-256 hash** — never plain text.
- Student names and attempt data never leave the device (no analytics, no crash reporting in v1).
- The app requests only the permissions it needs: camera, microphone (author mode only), storage read (for file picker and Downloads scan).
- Permissions are requested **at point of use** (just before the first camera/mic action), not at app launch.

---

## 10. File Organisation — Enforced Folder Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_spacing.dart
│   │   ├── app_motion.dart
│   │   ├── layout_breakpoints.dart
│   │   └── question_type_colors.dart
│   ├── errors/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── theme/
│   │   ├── author_theme.dart
│   │   ├── kiosk_theme.dart
│   │   └── text_theme.dart
│   └── utils/
│       ├── debouncer.dart
│       ├── file_utils.dart
│       └── uuid_generator.dart
│
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
│       ├── quiz/
│       ├── attempt/
│       └── io/
│
├── data/
│   ├── isar/
│   │   ├── collections/
│   │   └── embedded/
│   ├── repositories/
│   ├── mappers/              ← domain entity ↔ Isar model conversions
│   └── services/
│       ├── archive_service.dart
│       ├── json_import_service.dart
│       ├── media_service.dart
│       ├── grading_service.dart
│       └── intent_handler_service.dart
│
└── presentation/
    ├── providers/            ← one file per feature area
    ├── screens/
    │   ├── mode_selection/
    │   ├── setup/
    │   ├── author/
    │   │   ├── library/
    │   │   ├── editor/
    │   │   │   ├── canvas/
    │   │   │   │   ├── mcq/
    │   │   │   │   ├── matching/
    │   │   │   │   ├── hotspot/
    │   │   │   │   └── sequence/
    │   │   └── reports/
    │   └── kiosk/
    │       ├── entry/
    │       ├── player/
    │       ├── results/
    │       └── review/
    └── widgets/              ← shared, reusable widgets only
        ├── adaptive_scaffold/
        ├── question_type_badge.dart
        ├── save_indicator.dart
        ├── media_attachment_row.dart
        └── quiz_status_badge.dart
```

---

## 11. Feature Implementation Order (Phase 5 Sequence)

When implementing features in Phase 5, follow this dependency order. Do not skip ahead:

```mermaid
flowchart TD
    S1["1. Flutter project scaffold\n(pubspec, AndroidManifest, folders)"]
    S2["2. core/ layer\n(constants, theme, errors, utils)"]
    S3["3. domain/ layer\n(entities, repositories, use cases)"]
    S4["4. data/isar/ layer\n(collections, embedded, code-gen)"]
    S5["5. data/repositories/ + mappers"]
    S6["6. data/services/\n(grading, media, archive, JSON import)"]
    S7["7. presentation/providers/\n(Riverpod providers)"]
    S8["8. App shell + routing\n(go_router, adaptive scaffold)"]
    S9["9. Quiz library screen"]
    S10["10. Question editor\n(MCQ → Matching → Hotspot → Sequence)"]
    S11["11. Kiosk player flow"]
    S12["12. .quiz export / import + Android intent"]
    S13["13. JSON bulk import"]
    S14["14. Reports + CSV export"]

    S1-->S2-->S3-->S4-->S5-->S6-->S7-->S8-->S9-->S10-->S11-->S12-->S13-->S14
```

---

## 12. Out of Scope for v1 (Do Not Implement)

- Any network/cloud feature
- Audio recording as an answer type (audio question **prompts** are in scope)
- Partial credit scoring
- Multi-language / localisation
- Windows desktop active testing
- QR code or Bluetooth quiz transfer
- Cloud backup / restore
- Student login with passwords or PINs
- Rich text in answer options (plain text only; rich text allowed in question body only)
- Video question media

---

*End of AGENTS.md*
*This file was generated at the end of Phase 4 and locks in all decisions made in Phases 1–3.*
*Any deviation from these rules requires an explicit user instruction to override.*
