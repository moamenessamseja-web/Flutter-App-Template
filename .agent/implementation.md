# Template implementation inventory

This file describes the reusable template only; generated applications must replace it with their own inventory.

| Item | Status | Evidence / boundary |
|---|---|---|
| App identity bootstrap and non-destructive re-initialization | Implemented, not yet verified | Local template self-test covers data and memory preservation (42/42); Build APK CI on the final branch is pending. |
| Optional Ops and removal of sample task queue | Implemented, not yet verified | Template and gateway local fixtures pass (42/42 and 46/46); there is no green PR CI for this wave yet. |
| Per-app Arabic/English language selection and persisted preference | Implemented, not yet verified | Controller, localization, and failure-path tests are added; Lockfile workflow succeeded; Flutter tests/analysis/build and device check remain pending. |
| New-app agent entry path through the Flutter gateway | Implemented, not yet verified | Startup, brief, memory, feature-branch, PR, and optional-Ops guidance is documented on the gateway branch; PR CI remains pending. |
