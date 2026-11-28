# FRONTEND_USAGE_NOTES.md
## QuizCreator — Product Specification & User Experience (Rev 2)

> [!NOTE]
> This document defines the **end-to-end user experience** for the QuizCreator Flutter application.
> It is the authoritative reference for all subsequent architecture and design phases.
> No implementation decisions are made here — only behaviour, flows, and UX intent.

---

## 0. Confirmed Scope (v1)

| Dimension | Decision |
|---|---|
| **Primary platform** | Android (Redmi 15C, ~450 dp logical width, 720×1600 px HD+) |
| **Secondary platform** | Windows desktop (scaffolded, not actively tested in v1) |
| **Responsiveness** | Adaptive — phone-first single-column; split-pane on ≥ 600 dp |
| **Partial credit** | All-or-nothing per question |
| **Student identity** | Free-text name entry |
| **Audio answer recording** | Out of scope for v1 (audio question prompts still supported) |
| **Language** | Single language (English) |
| **Internet requirement** | None — fully offline |

---

## 1. Application Concept

QuizCreator is an **offline-first** assessment platform with two distinct operational personas:

| Persona | Role | Primary Device State |
|---|---|---|
| **Teacher / Author** | Creates and manages quizzes | Unlocked, full UI |
| **Student / Kiosk** | Takes assessments | Locked-down, touch-only |

The app ships as a single binary. Mode selection happens at launch via a PIN-gated entry screen.

---

## 2. Responsive Layout System

### 2.1 Breakpoints

| Screen Width | Layout Mode | Device Examples |
|---|---|---|
| **< 600 dp** | Single-column (phone) | Redmi 15C (~450 dp) |
| **600–840 dp** | Split-pane narrow | Small tablets, foldables |
| **> 840 dp** | Split-pane full | Standard tablets, Windows desktop |

### 2.2 Phone Layout (< 600 dp) — Primary Target

On the Redmi 15C and similar phones, the UI is **fully single-column**:

- **Author Mode:** Hamburger menu → slide-out Drawer for quiz/question list. Editor occupies the full screen. A floating bottom bar shows the current question number and save status.
- **Student Mode:** Full-screen question view, same as larger screens (no sidebar needed).
- No element is ever clipped or requires horizontal scrolling.

### 2.3 Tablet / Large Screen Layout (≥ 600 dp)

Uses a **split-pane master-detail** layout:
- `NavigationRail` pinned to the left edge (icon + label).
- Sidebar panel (fixed 280 dp) shows question list.
- Editor canvas occupies remaining width.

---

## 3. Application Entry & Mode Selection

### 3.1 Launch Screen

```
┌─────────────────────────────────────────┐
│         QuizCreator                     │
│                                         │
│   [ 📝 Author Mode ]                    │
│        Enter teacher PIN                │
│                                         │
│   [ 🎓 Start Assessment ]               │
│        (opens student entry)            │
└─────────────────────────────────────────┘
```

- **Author Mode** is protected by a numeric PIN (4–8 digits), set during first-run setup.
- **Student Mode** is open — students identify themselves inside the flow.

### 3.2 First-Run Setup
On first launch the app runs a quick setup wizard:
1. Set teacher PIN.
2. Name the classroom (stored locally, used in export metadata).
3. Optionally import a `.quiz` archive to pre-populate the library.
4. App scans `Downloads/` for any `.quiz` files and prompts to import them.

---

## 4. Teacher / Author Mode

### 4.1 Phone Layout (< 600 dp)

```
┌──────────────────────────────────────┐
│ ≡  QuizCreator        [💾 Saving…]  │  ← App bar
├──────────────────────────────────────┤
│                                      │
│   Question editor (full screen)      │
│   Q4 — Drag-and-Drop Matching        │
│                                      │
├──────────────────────────────────────┤
│ Q 4/12  ◀ Prev   Next ▶  [+ Add Q] │  ← Bottom bar
└──────────────────────────────────────┘
```

Drawer (opened via hamburger):
```
┌─────────────────────────────┐
│  Chapter 3 Quiz             │
│  ─────────────────────────  │
│  Q1 ✅ MCQ                  │
│  Q2 ✅ Hotspot              │
│  Q3 ✅ Sequence             │
│  Q4 🔵 Drag-Drop  ◄ active │
│  [+ Add Question]           │
│  ─────────────────────────  │
│  [📚 Quiz Library]          │
│  [📤 Export]                │
│  [📥 Import]                │
│  [⚙️ Settings]             │
└─────────────────────────────┘
```

### 4.2 Tablet Layout (≥ 600 dp)

```
┌──────────────────────────────────────────────────────────────────┐
│  NavigationRail  │  Quiz Library Panel  │  Editor Canvas         │
│  (icon + label)  │  (question list)     │  (active question)     │
│                  │                      │                        │
│  [📚 Library]    │  Chapter 3 Quiz      │  Q4. Drag-and-Drop    │
│  [➕ New Quiz]   │  ─────────────────   │  ─────────────────    │
│  [📤 Export]     │  Q1 ✅ MCQ          │  [editor content]      │
│  [📥 Import]     │  Q2 ✅ Hotspot      │                        │
│  [⚙️ Settings]  │  Q3 ✅ Sequence     │  [ Question Settings ] │
│                  │  Q4 🔵 Drag-Drop   │                        │
│                  │  [+ Add Question]   │                        │
└──────────────────────────────────────────────────────────────────┘
```

### 4.3 Quiz Library

- All locally stored quizzes displayed as **cards**: title, question count, last-modified date, status badge (Draft / Ready / Archived).
- Long-press a card: context menu — Edit, Duplicate, Export `.quiz`, Delete.
- FAB (`+`) creates a new blank quiz.

### 4.4 Quiz-Level Settings (Modal Sheet)

- Title, description, subject/category tag.
- Time limit (optional, per-quiz or per-question).
- Passing score threshold (%).
- Shuffle questions (on/off).
- Shuffle answer options (on/off per question type).
- Allow review after submission (on/off).

### 4.5 Question Editor Canvas

All question types share a **common header section**:
- Question number (auto-assigned).
- Question type selector (segmented chip: MCQ / Drag-Drop / Hotspot / Sequence).
- Point value (numeric stepper).
- Per-question time override (optional).
- Rich-text question body (bold, italic, inline image).
- Media attachment row (📷 camera, 🎙 audio prompt, 📁 file picker).

#### 4.5.1 Multiple Choice (MCQ)

```
┌───────────────────────────────────────────────┐
│  Question Body (rich text)                    │
│                                               │
│  ○  Option A  [edit]  [🗑]  [ Mark Correct ✓]│
│  ○  Option B  [edit]  [🗑]                   │
│  ○  Option C  [edit]  [🗑]                   │
│  ○  Option D  [edit]  [🗑]                   │
│                                               │
│  [+ Add Option]   ☐ Allow multiple correct   │
│                                               │
│  Feedback (optional):                         │
│  Correct: [ _________________________ ]       │
│  Incorrect: [ _______________________ ]       │
└───────────────────────────────────────────────┘
```

- Min 2 options, max 8.
- Options can contain text or a single image.
- "Allow multiple correct" toggles from radio to checkbox in student mode.
- Grading: all-or-nothing (all correct options must be selected, no incorrect ones).

#### 4.5.2 Drag-and-Drop Matching

```
┌──────────────────────────────────────────────┐
│  PROMPTS              │  RESPONSES           │
│  ─────────────────── │  ──────────────────  │
│  1. Capital of France │  [ London        ]   │
│  2. Capital of UK     │  [ Paris         ]   │
│  3. Capital of Japan  │  [ Tokyo         ]   │
│                       │  [ Berlin        ]   │
│                                              │
│  [+ Add Pair]   [+ Add Distractor]           │
└──────────────────────────────────────────────┘
```

- Author defines prompt-response pairs + optional distractors (extra responses).
- Both prompts and responses can be text or images.
- Grading: all-or-nothing (all pairs must be correctly matched).

#### 4.5.3 Hotspot (Click-Map)

```
┌─────────────────────────────────────────────┐
│  [ 📷 Upload Image / Capture ]              │
│  ┌───────────────────────────────────────┐  │
│  │  [image]                              │  │
│  │     ┌───────┐                         │  │
│  │     │ Zone1 │◄─ drag to resize        │  │
│  │     └───────┘                         │  │
│  └───────────────────────────────────────┘  │
│                                             │
│  Zones: [ Zone1 ✅ Correct ] [+ Add Zone]   │
│  Allow multiple correct zones: ☐            │
└─────────────────────────────────────────────┘
```

- Zones are rectangular — tap-drag on image to define.
- Each zone: labeled, toggled correct/incorrect.
- Grading: tap inside any correct zone = correct; on phone, zone touch targets are enlarged slightly to compensate for finger imprecision.

#### 4.5.4 Sequencing

```
┌─────────────────────────────────────────────┐
│  Instruction: "Put these events in order:"  │
│                                             │
│  1. [ First item text    ] [↑] [↓] [🗑]    │
│  2. [ Second item text   ] [↑] [↓] [🗑]    │
│  3. [ Third item text    ] [↑] [↓] [🗑]    │
│                                             │
│  [+ Add Item]                               │
└─────────────────────────────────────────────┘
```

- Author defines items in correct order. Student receives them shuffled.
- Items can be text or images.
- Grading: all-or-nothing (every item in correct position).

### 4.6 Question List Sidebar — Interactions

| Gesture | Action |
|---|---|
| Tap | Select & open in canvas |
| Long-press + drag | Reorder question |
| Swipe left | Reveal delete option |
| Tap `+` | Add new question after current |

### 4.7 Media Handling

#### Media Sources
| Source | Trigger | Stored As |
|---|---|---|
| **Device Camera** | Tap 📷 | Photo → app private media dir |
| **Device Microphone** | Tap 🎙 | Audio prompt → app private media dir |
| **File System / Gallery** | Tap 📁 | Copied to app private media dir |

#### Storage Rules
- All media is copied to the app's **private local media directory** (`/app_data/media/<quiz_id>/`).
- **Network URLs are never stored** — only absolute local file paths.
- When a question is deleted, its orphaned media is flagged for garbage collection.
- Media previews: thumbnails (images) or waveform chips (audio) inline in editor.

### 4.8 Autosave Behavior

- Every edit triggers a **debounced autosave** (2-second delay after last change).
- Subtle "Saving…" / "Saved ✓" indicator in the app bar / canvas corner.
- On app backgrounding, a **synchronous save** fires immediately.
- Unsaved-indicator dot on the sidebar item for questions with pending changes.

---

## 5. Quiz Distribution — Pre-loading on Student Devices

> This feature replaces the Wondershare `.exe` installer experience for Android.

### 5.1 Concept

The teacher creates quizzes on their device, exports a `.quiz` archive, and distributes it to student devices. The `.quiz` file is the universal distribution unit.

### 5.2 Distribution Flow

```
Teacher Device                    Student Device
─────────────────                 ─────────────────────────────────
Author Mode                       Install QuizCreator (once, via APK)
    │                                       │
    ▼                                       │
Export .quiz ──→ WhatsApp / USB / BT ──→  Tap .quiz file in Files app
                                            │
                                            ▼
                                    Android opens QuizCreator
                                    (registered .quiz file handler)
                                            │
                                            ▼
                                    Auto-import dialog
                                    ("Import 'Chapter 3 Quiz'?")
                                            │
                                            ▼
                                    Quiz available in Kiosk mode
```

### 5.3 Android Intent Registration

- The app registers as the **system file handler** for `.quiz` files (`application/x-quizcreator` MIME type and `.quiz` extension).
- Tapping a `.quiz` file anywhere (Downloads, WhatsApp, email attachment) opens QuizCreator and triggers the import flow.
- On cold start, the app scans `Downloads/` and external storage root for unimported `.quiz` files and shows a badge.

### 5.4 Import Conflict Resolution

If a quiz with the same ID already exists:
```
┌────────────────────────────────────────┐
│  "Chapter 3 Quiz" already exists.      │
│                                        │
│  [ Replace Existing ]                  │
│  [ Keep Both ]                         │
│  [ Cancel ]                            │
└────────────────────────────────────────┘
```

---

## 6. JSON Bulk Import (from Google Docs / Text Editor)

> This feature allows teachers to create questions in a structured JSON file (using Google Docs, Notepad, etc.) and import them in bulk, eliminating manual entry for large question sets.

### 6.1 Workflow

1. Teacher writes or pastes questions into a JSON file following the QuizCreator schema.
2. Saves the `.json` file (locally, via Google Drive download, Docs export, etc.).
3. In Author Mode → Library → `⋮` menu → **Import from JSON**.
4. App validates the file, shows a preview, and creates the questions on confirm.

### 6.2 JSON Schema

```json
{
  "quiz": {
    "title": "Chapter 3 Quiz",
    "description": "Optional description",
    "time_limit_seconds": 600,
    "passing_score_percent": 70,
    "shuffle_questions": false,
    "allow_review": true
  },
  "questions": [
    {
      "type": "mcq",
      "body": "What is the capital of France?",
      "points": 1,
      "shuffle_options": true,
      "options": [
        { "text": "London",  "is_correct": false },
        { "text": "Paris",   "is_correct": true  },
        { "text": "Berlin",  "is_correct": false },
        { "text": "Madrid",  "is_correct": false }
      ],
      "feedback_correct": "Correct! Paris is the capital.",
      "feedback_incorrect": "The answer is Paris."
    },
    {
      "type": "sequence",
      "body": "Put these events in chronological order:",
      "points": 2,
      "items": ["WWI begins", "WWII begins", "Moon landing", "Fall of Berlin Wall"]
    },
    {
      "type": "matching",
      "body": "Match each country to its capital:",
      "points": 2,
      "pairs": [
        { "prompt": "France", "response": "Paris"  },
        { "prompt": "UK",     "response": "London" },
        { "prompt": "Japan",  "response": "Tokyo"  }
      ],
      "distractors": ["Berlin", "Madrid"]
    }
  ]
}
```

**Supported types via JSON import:** `mcq`, `sequence`, `matching`
**Not supported via JSON:** `hotspot` (requires image file → use `.quiz` archive for that)

### 6.3 Validation & Error Reporting

The app validates:
- Required fields are present per type.
- `type` field is one of the allowed values.
- MCQ has at least one `is_correct: true` option.
- Sequence has at least 2 items.
- Matching has at least 1 pair.

On validation failure, a scrollable error report is shown before any data is written:
```
⚠ Import Errors Found (2)
──────────────────────────────
Question 2: Missing required field "body"
Question 4: MCQ has no correct answer marked
──────────────────────────────
[ Fix in Editor after partial import ]  [ Cancel ]
```

"Fix in Editor" imports valid questions and opens invalid ones flagged in red for manual correction.

### 6.4 Import Preview Screen

```
┌────────────────────────────────────────────┐
│  Importing: "Chapter 3 Quiz"               │
│  12 questions found — 11 valid, 1 error    │
│                                            │
│  ✅ Q1  MCQ — "Capital of France?"         │
│  ✅ Q2  Sequence — "Order these events"    │
│  ❌ Q3  MCQ — Missing correct answer       │
│  ✅ Q4  Matching — "Match capitals"        │
│  ...                                       │
│                                            │
│  [ Import Valid (11) ]  [ Cancel ]         │
└────────────────────────────────────────────┘
```

---

## 7. Student / Kiosk Mode

### 7.1 Kiosk Entry Flow

```
┌──────────────────────────────┐
│  Enter Your Name             │
│  [ ______________________ ]  │
│                              │
│  Select Assessment:          │
│  ○  Chapter 3 Quiz           │
│  ○  Mid-Term Review          │
│                              │
│  [ Begin Assessment ]        │
└──────────────────────────────┘
```

- Student enters their **display name** (stored with the attempt).
- Selects from available Ready quizzes.
- Optional per-quiz PIN to restrict access.

### 7.2 Kiosk Lockdown

Once assessment begins:
- Author UI, NavigationRail/Drawer are **hidden**.
- System back button is **intercepted** (requires teacher PIN to exit).
- App requests **wakelock** (screen stays on).
- Android **kiosk / pinned screen mode** requested via platform channel.

### 7.3 Assessment Player (Phone Layout)

```
┌───────────────────────────────────────────────────────────┐
│  Chapter 3 Quiz        Q 4 / 12       ⏱ 08:32 remaining  │
│ ─────────────────────────────────────────────────────────  │
│                                                           │
│       Question body text / image / audio player           │
│                                                           │
│ ─────────────────────────────────────────────────────────  │
│  [ Answer area — varies by question type ]                │
│                                                           │
│ ─────────────────────────────────────────────────────────  │
│  Progress: ██████████░░░░░░░░░░  33%                      │
│                      [ Next ▶ ]                           │
└───────────────────────────────────────────────────────────┘
```

- Full-screen, single-question view.
- Header: quiz title, current question index, timer.
- Footer: progress bar + Next. Previous appears after Q1 (if review is on).

### 7.4 Answer Interactions

| Type | Student Interaction |
|---|---|
| **MCQ** | Tap large radio/checkbox buttons (full-width touch area, min 48×48 dp) |
| **Drag-and-Drop** | Touch-drag response chips into drop zones; haptic feedback on drop |
| **Hotspot** | Tap image; animated pin marker appears; enlarged hit zones on phone |
| **Sequencing** | Long-press to pick up, drag to reorder vertical list |

### 7.5 Offline Autosave (Student Mode)

- Answer state is **written to SQLite immediately** after every answer change (no debounce).
- On crash/power-loss, student can resume from last saved answer.
- Resume detection: if an in-progress attempt is found for the same student+quiz, a **"Resume?"** dialog appears.

### 7.6 Submission & Instant Grading

1. Student taps **Submit Assessment**.
2. Confirmation dialog.
3. Score calculated **locally** (no network).
4. Results screen:

```
┌─────────────────────────────────────┐
│  Results: Chapter 3 Quiz            │
│                                     │
│  Student: Jane Smith                │
│  Score:   9 / 12   (75%)           │
│                   ✅ PASSED         │
│                                     │
│  [ Review Answers ]                 │
│  [ Done — Return to Start ]         │
└─────────────────────────────────────┘
```

5. Attempt data saved to SQLite (student name, answers, score, timestamps).

---

## 8. Reports (Author Mode)

- List of all attempts per quiz (student name, score, date/time, duration).
- Per-student drill-down: question-by-question answer review.
- Export results as **CSV** (shared via Android share sheet).
- Aggregate stats: class average, per-question difficulty.

---

## 9. Offline-First Guarantees

- App **never requires internet** for any feature.
- All quiz data, media, attempts, and results stored exclusively on-device.
- `.quiz` export/import and direct JSON import are the only data transfer pathways.
- No network image URLs stored — only local file paths.

---

## 10. Accessibility

- All interactive elements: **minimum 48×48 dp touch target**.
- Color is never the sole correctness indicator — icons + labels always accompany status colors.
- Audio question prompts include an optional **transcript/caption** field.
- Font sizes respect the system accessibility scale.

---

*End of FRONTEND_USAGE_NOTES.md — Phase 1 (Rev 2)*
*Awaiting author review and approval before proceeding to Phase 2.*
