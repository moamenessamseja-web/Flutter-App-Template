# Template implementation inventory

This file describes the reusable template only; generated applications must replace it with their own inventory.

| Item | Status | Evidence / boundary |
|---|---|---|
| App identity bootstrap and non-destructive re-initialization | Implemented, not yet verified | Shell self-test must be rerun after the current memory-manifest change; GitHub Actions is the final judge. |
| Optional Ops and removal of sample task queue | Implemented, not yet verified | Local shell self-test passed before the current language work; no PR CI has run for the branch. |
| Per-app Arabic/English language selection and persisted preference | Implemented, not yet verified | New behavior and storage tests are awaiting the pinned Flutter CI run; not device-tested. |
| New-app agent entry path through the Flutter gateway | Implemented, not yet verified | Gateway documentation is being updated on its separate feature branch; no PR or merge yet. |
