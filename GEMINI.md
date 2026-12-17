# Project Architecture & Strict Coding Rules (Flutter Clean Architecture + Cubit)

## 1. Core Philosophy & Strict File Size Limit

- **HARD LIMIT: Never exceed 100 lines per Dart file** (ideal target: **30 to 80 lines**).
- NEVER put an entire feature, multiple public/private widget classes, or mixed layers into one file.
- **One primary class per file** (exception: tiny sealed/immutable state subclasses inside `*_state.dart` only if the total file stays under 80 lines).
- Before writing any code for a new feature or service, **ALWAYS output the planned File Tree first** (including all granular widget files) and follow it strictly.
- **Self-Check Before Finishing:** Before completing any task, check the line count of every created or modified file. If ANY file exceeds 100 lines, proactively split it into smaller widget/helper files immediately.

---

## 2. Exact Feature Folder Structure

Every new feature under `lib/features/<feature_name>/` MUST follow this exact directory and naming convention:

```text
<feature_name>/
├── data/
│   ├── model/
│   │   └── <name>_model.dart
│   └── repo/
│       └── <name>_repo_imp.dart
├── domain/
│   ├── entities/
│   │   └── <name>_entity.dart
│   └── repo/
│       └── <name>_repo.dart
└── presentation/
    ├── cubits/
    │   └── <action_name>/              # e.g., fetch_<name>/, update_<name>/, delete_<name>/
    │       ├── <action_name>_cubit.dart
    │       └── <action_name>_state.dart
    └── views/
        ├── <name>_view.dart            # Ultra-thin shell (< 40 lines)
        └── widgets/
            ├── <name>_view_body.dart   # Composition only (< 70 lines)
            ├── <section_name>_section.dart
            ├── <item_name>_card.dart
            ├── <action_name>_dialog.dart
            └── <action_name>_bottom_sheet.dart


## Strict One-Widget-Per-File Policy (MANDATORY)

- **One Widget Class Per File:** Every `StatelessWidget` or `StatefulWidget` MUST live in its own dedicated `.dart` file. NEVER define two or more widget classes in the same file.
- **No Private/Inline Widgets in the Same File:** NEVER create private helper widget classes (e.g., `class _SummaryCard extends StatelessWidget`) or large `Widget _build...()` methods inside a screen or another widget's file. Even small sub-widgets must be created as public widget classes in their own separate files.
- **Where to Place New Widget Files:**
  - Feature-specific widgets → `lib/features/<feature_name>/widgets/<widget_name>.dart` (or `<current_feature_dir>/widgets/<widget_name>.dart` matching the project's existing folder structure).
  - Reusable/shared widgets → `lib/core/widgets/<widget_name>.dart` (or `lib/shared/widgets/<widget_name>.dart`).
- **Naming Convention:** File name must strictly match the widget class name in `snake_case` (e.g., `CustomerDebtCard` → `customer_debt_card.dart`).
- **File Length Limit:** Keep every Dart file under **100 lines**. If adding UI pushes a file near
```
