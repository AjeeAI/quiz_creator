# FRONTEND_DESIGN_NOTES.md
## QuizCreator — UI Design System

> [!NOTE]
> This document defines the visual and interaction design language for QuizCreator.
> It is the authoritative reference for all widget implementation in Phase 5.
> All decisions are grounded in Material 3 and validated against the Redmi 15C (~450 dp).

---

## 1. Design Principles

| Principle | Meaning in Practice |
|---|---|
| **Offline-confident** | No spinners waiting for network. Every action is instant or shows local progress. |
| **Mode-distinct** | Author Mode and Kiosk Mode must feel visually different — a student should never feel like they are in a teacher's tool. |
| **Touch-first, stylus-friendly** | All targets ≥ 48×48 dp. No hover-only affordances. |
| **Legibility over decoration** | High contrast, generous line-height, minimal visual noise — especially in Kiosk mode where students may be stressed or in bright classrooms. |
| **Responsive without branching logic in widgets** | Widgets are unaware of breakpoints. The scaffold adapts; the widgets stay pure. |

---

## 2. Responsive Scaffold Strategy

### 2.1 Breakpoints

```dart
// core/constants/layout_breakpoints.dart
class Breakpoints {
  static const double compact  = 0;     // < 600 dp   → phone (Redmi 15C ~450 dp)
  static const double medium   = 600;   // 600–840 dp → small tablet / foldable
  static const double expanded = 840;   // > 840 dp   → large tablet / desktop
}
```

### 2.2 Adaptive Navigation Component Map

| Screen Width | Navigation | Sidebar | FAB Position |
|---|---|---|---|
| < 600 dp (compact) | `Drawer` (hamburger in AppBar) | Hidden; replaced by modal bottom sheet | Bottom-right |
| 600–840 dp (medium) | `NavigationRail` (icons only, no labels) | 240 dp fixed panel | Rail bottom |
| > 840 dp (expanded) | `NavigationRail` (icons + labels) | 280 dp fixed panel | Rail bottom |

```mermaid
flowchart LR
    subgraph Compact["Compact — Redmi 15C"]
        direction TB
        CA["AppBar\n≡ Hamburger"]
        CB["Full-screen content"]
        CC["Bottom bar\n(Q nav + save status)"]
    end

    subgraph Medium["Medium — Small Tablet"]
        direction TB
        MA["NavigationRail\n(icons)"]
        MB["240dp Sidebar"]
        MC["Editor Canvas"]
    end

    subgraph Expanded["Expanded — Large Tablet"]
        direction TB
        EA["NavigationRail\n(icons + labels)"]
        EB["280dp Sidebar"]
        EC["Editor Canvas"]
    end
```

### 2.3 `flutter_adaptive_scaffold` Usage

Use `AdaptiveScaffold` from `package:flutter_adaptive_scaffold` as the root shell:

- `destinations` maps to `NavigationRailDestination` on medium/expanded and `DrawerItem` on compact.
- `body` and `secondaryBody` map to sidebar + canvas on medium/expanded.
- On compact, `secondaryBody` is `null` — the sidebar is replaced by a `DraggableScrollableSheet`.

---

## 3. Color System — Material 3 Tokens

Two distinct **ColorScheme** instances are defined: one for Author Mode, one for Kiosk Mode. The app switches `Theme.of(context)` at the mode boundary.

### 3.1 Author Mode Palette

> Calm, professional, blue-leaning. Designed for extended editing sessions.

| Token | Hex | Usage |
|---|---|---|
| `primary` | `#1A6BC4` | Rail active icons, FAB, primary buttons, selected states |
| `onPrimary` | `#FFFFFF` | Text/icons on primary surfaces |
| `primaryContainer` | `#D6E4FF` | Selected question item background in sidebar |
| `secondary` | `#4A6741` | Save-confirmed indicator, "Ready" status badge |
| `secondaryContainer` | `#CBE6C3` | Ready badge background |
| `error` | `#BA1A1A` | Delete actions, validation errors, save-failed state |
| `surface` | `#F8F9FF` | App background, cards |
| `surfaceContainerLow` | `#EEEEF8` | Sidebar panel background |
| `surfaceContainerHigh` | `#E3E4EF` | Editor canvas background |
| `outline` | `#757780` | Card borders, dividers, inactive icons |
| `outlineVariant` | `#C5C6D0` | Subtle dividers, text field borders |

### 3.2 Kiosk Mode Palette

> High-contrast, bold, orange-accent. Designed for readability under classroom lighting on a budget phone screen.

| Token | Hex | Usage |
|---|---|---|
| `primary` | `#C25A00` | Next/Submit buttons, progress bar fill |
| `onPrimary` | `#FFFFFF` | Text on primary buttons |
| `primaryContainer` | `#FFDCC2` | Selected answer highlight (MCQ) |
| `onPrimaryContainer` | `#3A1800` | Text on selected answer |
| `secondary` | `#006B54` | Correct answer reveal (post-submission) |
| `error` | `#BA1A1A` | Incorrect answer reveal |
| `surface` | `#FFFBFF` | Question background |
| `surfaceContainerHigh` | `#EDE0D4` | Answer option card background (unselected) |
| `onSurface` | `#1C1B1E` | Primary text — maximum contrast |
| `outline` | `#857367` | Option card borders |

### 3.3 Semantic Color Aliases

Defined as `extension` on `ColorScheme` — never reference hex values directly in widgets:

```dart
// Conceptual usage in widgets
context.colorScheme.quizStatusColor(QuizStatus.ready)    // → secondary
context.colorScheme.quizStatusColor(QuizStatus.draft)    // → outline
context.colorScheme.quizStatusColor(QuizStatus.archived) // → surfaceVariant
```

### 3.4 Status Badge Colors

| Status | Background | Text | Icon |
|---|---|---|---|
| **Draft** | `surfaceContainerHigh` | `onSurfaceVariant` | `edit_outlined` |
| **Ready** | `secondaryContainer` | `onSecondaryContainer` | `check_circle_outline` |
| **Archived** | `surfaceContainerLowest` | `outline` | `archive_outlined` |

### 3.5 Question Type Accent Colors

Each question type gets a distinct accent used in the sidebar badge and type selector chip — these are fixed semantic colors, not theme-dependent:

| Type | Color Name | Hex |
|---|---|---|
| MCQ | Blue | `#1565C0` |
| Matching | Purple | `#6A1B9A` |
| Hotspot | Teal | `#00695C` |
| Sequence | Amber | `#E65100` |

---

## 4. Typography — Material 3 Type Scale

Base font: **`Nunito`** (Google Fonts) — rounded, legible at small sizes, friendly for education context.
Fallback: `sans-serif`.

### 4.1 Type Scale Mapping

| M3 Role | Size | Weight | Line Height | Usage |
|---|---|---|---|---|
| `displayLarge` | 57 sp | 400 | 64 sp | — (not used) |
| `displayMedium` | 45 sp | 400 | 52 sp | Results score ("75%") |
| `headlineLarge` | 32 sp | 600 | 40 sp | Quiz title on library card |
| `headlineMedium` | 28 sp | 600 | 36 sp | Kiosk question body (large) |
| `headlineSmall` | 24 sp | 600 | 32 sp | Section headers in editor |
| `titleLarge` | 22 sp | 600 | 28 sp | Question type selector label |
| `titleMedium` | 16 sp | 600 | 24 sp | Sidebar question item title |
| `titleSmall` | 14 sp | 600 | 20 sp | Card metadata (date, count) |
| `bodyLarge` | 16 sp | 400 | 24 sp | Question body text (author) |
| `bodyMedium` | 14 sp | 400 | 20 sp | Option text, form fields |
| `bodySmall` | 12 sp | 400 | 16 sp | Timestamps, captions |
| `labelLarge` | 14 sp | 600 | 20 sp | Button labels, chip labels |
| `labelMedium` | 12 sp | 600 | 16 sp | Status badges, tab labels |
| `labelSmall` | 11 sp | 500 | 16 sp | Question index ("Q4/12") |

### 4.2 Kiosk Mode Type Overrides

In Kiosk mode the `TextTheme` is scaled up for classroom readability:

| Author Role | Kiosk Override | Reason |
|---|---|---|
| `bodyLarge` (16 sp) | **18 sp** | Question body more legible |
| `headlineMedium` (28 sp) | **30 sp** | Large-format question emphasis |
| `labelLarge` (14 sp) | **16 sp** | Button labels easier to read |

These are applied via `Theme(data: kioskTheme, child: ...)` wrapping the `KioskShell` only.

---

## 5. Touch Target & Spacing System

### 5.1 Minimum Touch Targets

> [!IMPORTANT]
> All interactive elements MUST meet the **48×48 dp minimum** touch target regardless of their visual size. Use `SizedBox` or `Padding` wrappers to extend hit areas without increasing visual footprint.

| Component | Visual Size | Touch Target |
|---|---|---|
| MCQ radio/checkbox option row | Full row width × auto | Full row width × **min 56 dp** |
| Sidebar question item | Full panel width × auto | Full panel width × **min 56 dp** |
| NavigationRail icon | 24 dp icon | **48×48 dp** hit area |
| Hotspot zone (drawing) | Defined by author | Expanded 8 dp inset for touch |
| Drag handle on sequence item | 24 dp icon | **48×48 dp** |
| Type selector chip | auto × 32 dp | **auto × 48 dp** |
| Delete / swipe action | full width × 48 dp | — (already full width) |

### 5.2 Spacing Scale

All spacing uses multiples of **4 dp** (Material baseline):

| Token | Value | Usage |
|---|---|---|
| `space2` | 2 dp | Icon-to-label micro gap |
| `space4` | 4 dp | Internal chip padding |
| `space8` | 8 dp | Between related items |
| `space12` | 12 dp | Card internal padding (compact) |
| `space16` | 16 dp | Standard section padding |
| `space24` | 24 dp | Between sections |
| `space32` | 32 dp | Screen edge padding (expanded) |
| `space48` | 48 dp | Top safe-area compensation |

Screen edge padding on compact (phone): **16 dp** horizontal.
Screen edge padding on expanded (tablet): **24–32 dp** horizontal.

### 5.3 Card Geometry

All quiz and question cards use:
- Corner radius: **12 dp** (M3 `CardDefaults.shape`)
- Elevation: `0` (flat with border) in Author mode, `1` (subtle shadow) in Kiosk mode
- Border: `1 dp` solid `outlineVariant`

---

## 6. Component Specifications

### 6.1 Quiz Library Card

```
┌─────────────────────────────────────────────────┐  ← 12dp radius
│  🔵 Biology                          [ Ready ✓] │  ← category chip + status badge
│                                                 │
│  Chapter 3 Quiz                                 │  ← headlineMedium
│  12 questions · Last edited Oct 15              │  ← bodySmall, outline color
│                                                 │
│  ──────────────────────────────────────────     │
│  [✏️ Edit]    [📤 Export]    [⋮ More]           │  ← labelLarge buttons, 48dp height
└─────────────────────────────────────────────────┘
```

- Card takes full column width on compact, 2-column grid on expanded.
- Long-press → selection mode (checkboxes appear for bulk export/delete).

### 6.2 Sidebar Question Item (Medium / Expanded)

```
┌────────────────────────────────────────┐
│  ●  Q4  [🟣 Matching]   ✱ unsaved     │  ← 56dp height minimum
│     "Match each country to its..."    │  ← bodyMedium, max 1 line, ellipsis
└────────────────────────────────────────┘
```

- Active item: `primaryContainer` background, `primary` left border (3 dp).
- Unsaved dot (✱): `error` color, 8 dp circle, top-right corner.
- Drag handle: visible only during long-press reorder mode.
- Swipe left reveals: `[🗑 Delete]` action in `error` color.

### 6.3 MCQ Option Row (Kiosk Mode)

```
┌──────────────────────────────────────────────┐  ← min 56dp height
│  ○   Paris                                   │  ← radio 24dp + bodyLarge 18sp
└──────────────────────────────────────────────┘
```

- Full-width tap area — the entire row is the tap target.
- Selected state: `primaryContainer` background + `primary` left border (4 dp).
- After submission — correct: `secondaryContainer` + ✓ icon. Incorrect: `errorContainer` + ✗ icon.
- Spacing between options: **8 dp** on compact, **12 dp** on expanded.

### 6.4 Drag-and-Drop Matching (Kiosk Mode)

On **compact (phone)**: use a **tap-to-select** model instead of physical drag — tap a response chip to select it, then tap its matching prompt slot to connect them. Physical drag across a small phone screen is error-prone.

On **expanded (tablet)**: use physical touch-drag between columns.

```
Compact phone layout:
┌──────────────────────────────────┐
│  PROMPTS                         │
│  1. Capital of France  [ ? ]     │  ← tap slot to assign
│  2. Capital of UK      [ ? ]     │
│                                  │
│  ──────────────────────────────  │
│  RESPONSES (tap to select)       │
│  [ Paris ]  [ London ]  [ Tokyo ]│  ← chips, selected one highlights
└──────────────────────────────────┘

Expanded tablet layout (side by side):
┌──────────────────┬───────────────┐
│  PROMPTS         │  RESPONSES    │
│  1. France  ──── │──→ [ Paris ]  │  ← drag line drawn between
│  2. UK      ──── │──→ [       ]  │
└──────────────────┴───────────────┘
```

### 6.5 Hotspot Zone Drawing (Author Mode)

On the image preview, the author draws rectangular zones:

- **Draw mode (default):** touch-drag on blank image area → rectangle appears with animated dashed border.
- **Select mode:** tap existing zone → shows resize handles (corner + edge, 24 dp circles as handles).
- Selected zone overlay: semi-transparent `primary` fill (20% opacity) + solid `primary` 2 dp border.
- Correct zones: `secondary` color overlay.
- Incorrect zones: `error` color overlay.
- Minimum zone size: **48×48 dp** to ensure it is always tappable by students.

### 6.6 Sequence Item Row (Both Modes)

```
┌─────────────────────────────────────────────────┐  ← min 56dp height
│  ⠿   WWI begins                                 │  ← drag handle + bodyLarge
└─────────────────────────────────────────────────┘
```

- Drag handle (⠿): `GestureDetector` with `LongPressDraggable` — on compact, this is the only drag in the app (single-column, vertical drag, no cross-screen movement).
- During drag: lifted item has `elevation: 4` shadow, destination slot shows dashed border placeholder.
- Haptic feedback: `HapticFeedback.lightImpact()` on pick-up, `HapticFeedback.mediumImpact()` on drop.

### 6.7 Save Status Indicator

| State | Widget | Appearance |
|---|---|---|
| `idle` | Nothing | — |
| `dirty` | Dot on sidebar question item | 8 dp `error`-colored circle |
| `saving` | Caption + spinner in AppBar trailing | "Saving…" + `CircularProgressIndicator` (16 dp, strokeWidth: 2) |
| `saved` | Caption in AppBar trailing | "✓ Saved" in `secondary` color, fades after 3s |
| `error` | `SnackBar` | "Could not save — tap to retry" with Retry action |

### 6.8 Timer Widget (Kiosk Mode)

```
⏱ 08:32
```

- Displayed in AppBar trailing position.
- Color: `onSurface` normally → `error` when < 60 seconds remaining.
- Pulses (scale animation 1.0 → 1.1 → 1.0) every second when < 30 seconds.
- Uses `AnimatedDefaultTextStyle` for smooth color transition.

### 6.9 Progress Bar (Kiosk Mode)

Uses `LinearProgressIndicator` with `value = currentIndex / totalQuestions`.
- Height: **8 dp** (overridden from M3 default 4 dp) for better visibility on phone.
- Color: `primary` (orange in kiosk theme).
- `BorderRadius`: 4 dp on all corners.

---

## 7. Screen-by-Screen Layout Specifications

### 7.1 Mode Selection Screen

```
┌─────────────────────────────────┐
│                                 │
│                                 │
│     [App Logo / Icon]           │  ← centered, 80×80 dp
│     QuizCreator                 │  ← headlineLarge
│                                 │
│                                 │
│  ┌───────────────────────────┐  │
│  │  📝  Author Mode          │  ← FilledButton, full width, 56dp height
│  └───────────────────────────┘  │
│                                 │
│  ┌───────────────────────────┐  │
│  │  🎓  Start Assessment     │  ← FilledTonalButton, full width, 56dp height
│  └───────────────────────────┘  │
│                                 │
│  v1.0.0                         │  ← bodySmall, outline color, bottom-center
└─────────────────────────────────┘
```

### 7.2 Quiz Library Screen (Compact — Phone)

```
┌──────────────────────────────────────────┐
│ ≡  QuizCreator         [🔍] [⋮]         │  ← AppBar
├──────────────────────────────────────────┤
│  My Quizzes                              │  ← titleLarge section header
│                                          │
│  ┌────────────────────────────────────┐  │
│  │ [card 1]                           │  │
│  └────────────────────────────────────┘  │
│  ┌────────────────────────────────────┐  │
│  │ [card 2]                           │  │
│  └────────────────────────────────────┘  │
│                                          │
│                                    [+]   │  ← FAB bottom-right
└──────────────────────────────────────────┘
```

### 7.3 Assessment Player Screen (Compact — Phone)

```
┌───────────────────────────────────────────┐
│  Chapter 3 Quiz   Q 4/12   ⏱ 08:32      │  ← AppBar, fixed
├───────────────────────────────────────────┤
│                                           │
│  [Optional audio player chip]             │  ← 48dp height chip
│                                           │
│  What is the capital of France?           │  ← headlineMedium (kiosk type)
│                                           │
│  [Optional image]                         │
│                                           │
├───────────────────────────────────────────┤
│  ○  London                                │  ← MCQ option row, 56dp each
│  ●  Paris            ◄ selected           │  ← primaryContainer bg
│  ○  Berlin                                │
│  ○  Madrid                                │
│                                           │
├───────────────────────────────────────────┤
│  ██████░░░░░░░░░░  33%                    │  ← LinearProgressIndicator 8dp
│                          [ Next ▶ ]       │  ← FilledButton, 48dp height
└───────────────────────────────────────────┘
```

### 7.4 Results Screen

```
┌─────────────────────────────────────────┐
│  QuizCreator                            │  ← AppBar (no back button in kiosk)
├─────────────────────────────────────────┤
│                                         │
│  🎉                                     │  ← 64dp emoji / animation
│  Chapter 3 Quiz                         │  ← headlineMedium
│  Jane Smith                             │  ← titleLarge, secondary color
│                                         │
│  ┌─────────────────────────────────┐    │
│  │         75%                     │    │  ← displayMedium, bold
│  │      9 / 12 points              │    │  ← bodyLarge
│  │      ✅  PASSED                 │    │  ← labelLarge, secondary color
│  └─────────────────────────────────┘    │
│                                         │
│  [ 📋 Review Answers ]                  │  ← OutlinedButton, full width
│  [ ✅ Done ]                            │  ← FilledButton, full width
│                                         │
└─────────────────────────────────────────┘
```

---

## 8. Motion & Animation

All animations use **M3 motion tokens** — no custom duration values:

| Token | Duration | Easing | Usage |
|---|---|---|---|
| `emphasized` | 500 ms | `Curves.easeInOutCubicEmphasized` | Screen transitions, sidebar open |
| `emphasizedDecelerate` | 400 ms | `Curves.easeOutCubicEmphasized` | Sheets, dialogs entering |
| `emphasizedAccelerate` | 200 ms | `Curves.easeInCubicEmphasized` | Sheets, dialogs exiting |
| `standard` | 300 ms | `Curves.easeInOutCubic` | State changes, color transitions |
| `standardDecelerate` | 250 ms | `Curves.easeOutCubic` | Items appearing |

**Specific animations:**
- Mode selection → Author/Kiosk: `FadeTransition` + `SlideTransition` (bottom-up, 400 ms emphasizedDecelerate).
- Question type chip switch: content area cross-fades (300 ms standard).
- MCQ option selection: background color `AnimatedContainer` (200 ms standard).
- Save status indicator: opacity fade-out after 3s (500 ms standard).
- Timer < 30s pulse: `ScaleTransition` 1.0→1.08 every 1s (200 ms easeInOut, repeats).
- Drag-and-drop lift: `elevation` animates from 0→4 (150 ms standardDecelerate).

---

## 9. Iconography

Use **Material Symbols** (`package:material_symbols_icons`) — outlined weight by default, filled variant for active/selected states.

| Context | Icon (outlined) | Icon (filled/active) |
|---|---|---|
| Quiz Library nav | `menu_book` | `menu_book` (filled) |
| New Quiz | `add_circle` | — |
| Export | `upload_file` | — |
| Import | `download` | — |
| Reports | `bar_chart` | `bar_chart` (filled) |
| Settings | `settings` | `settings` (filled) |
| MCQ type | `radio_button_unchecked` | — |
| Matching type | `compare_arrows` | — |
| Hotspot type | `touch_app` | — |
| Sequence type | `sort` | — |
| Camera | `photo_camera` | — |
| Microphone | `mic` | `mic` (filled, recording) |
| File picker | `folder_open` | — |
| Save (saved) | `check_circle` | — |
| Delete | `delete_outline` | — |
| Drag handle | `drag_handle` | — |
| Timer | `timer` | — |

---

## 10. Kiosk Mode Visual Distinction Checklist

To ensure a student never feels like they are in the author's tool:

- [ ] `ThemeData` is swapped entirely at the kiosk shell boundary (orange primary vs blue).
- [ ] `NavigationRail` and `Drawer` are **never rendered** in any kiosk screen.
- [ ] AppBar title is the **quiz name**, not "QuizCreator".
- [ ] No FABs, no Edit buttons, no Export options visible.
- [ ] Back navigation is **intercepted** — pressing back shows a PIN dialog, not the library.
- [ ] Font sizes are the kiosk-overridden larger scale.
- [ ] All answer interaction surfaces (option rows, drag targets) meet **56 dp minimum height** (extra buffer above the 48 dp rule for kiosk reliability).

---

## 11. Elevation & Shadow Strategy

QuizCreator uses **tonal elevation** (M3 default) — no heavy drop shadows:

| Surface | Elevation Level | Effect |
|---|---|---|
| App background | 0 | `surface` color |
| Cards (library) | 1 | `surfaceContainerLow` tint |
| Sidebar panel | 0 | `surfaceContainerLow` fill (no shadow) |
| Bottom sheet | 2 | `surfaceContainerHigh` tint + scrim |
| Dialogs | 3 | `surfaceContainer` tint |
| Dragged item | 4 | Clear lift shadow (during drag only) |
| Snack bar | 3 | — |

---

## 12. Accessibility Checklist

- [ ] All text meets **WCAG AA contrast** (4.5:1 for normal, 3:1 for large) in both Author and Kiosk themes.
- [ ] All interactive elements: `Semantics` label provided — no icon-only buttons without `tooltip`.
- [ ] `MediaQuery.textScaleFactor` is respected — no hardcoded pixel font sizes.
- [ ] Drag interactions have **alternative tap-to-reorder** controls (`↑` `↓` buttons) for accessibility.
- [ ] Audio question prompts render a **transcript chip** if the `bodyText` field is non-empty (the question body serves as the transcript).
- [ ] Hotspot tap confirmation: a **visible pin marker** always appears at the tapped location — colour alone is never the sole feedback.

---

*End of FRONTEND_DESIGN_NOTES.md — Phase 3*
*Awaiting author review and approval before proceeding to Phase 4.*
