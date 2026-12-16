# Project Architecture & Strict Coding Rules (Flutter Clean Architecture + Cubit)

## 1. Core Philosophy & File Size Discipline

- NEVER put an entire feature, multiple classes, or mixed layers into one file.
- Keep every file small, concise, and single-responsibility (strictly ~20 to 100 lines per file).
- Before writing any code for a new feature or service, ALWAYS output the planned File Tree first and wait for confirmation (or follow it strictly).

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
        ├── <name>_view.dart
        └── widgets/
            ├── <name>_view_body.dart
            └── <component_widget>.dart
```
