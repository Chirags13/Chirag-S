# Safety Dashboard App (Flutter + LDRA + VectorCAST)

This repository now contains a starter app and quality workflow scaffold for teams building safety-conscious systems.

## What is included

- A **Flutter app** with a dashboard UI in `lib/main.dart`.
- A **widget test** in `test/widget_test.dart`.
- A native safety sample in `native/safety/control_logic.c` that can be assessed by:
  - **LDRA** (static analysis/compliance checks)
  - **VectorCAST** (unit testing + coverage)
- CI workflow hooks in `.github/workflows/quality.yml`.

## Quick start

```bash
flutter pub get
flutter test
flutter run
```

## External tool hooks

```bash
scripts/run_ldra.sh
scripts/run_vectorcast.sh
```

> Note: LDRA and VectorCAST are commercial tools and typically run on self-hosted infrastructure.
