# Native safety logic

This folder contains safety-critical C code that can be validated with:

- **LDRA** for static analysis and compliance checks.
- **VectorCAST** for automated unit tests and structural coverage.

## Example process

1. Import `control_logic.c`/`.h` into LDRA and run your configured coding standard profile.
2. Generate a VectorCAST environment for `control_logic.c`.
3. Export reports (HTML/XML) and archive them in CI artifacts.
