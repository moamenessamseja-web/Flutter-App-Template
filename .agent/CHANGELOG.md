# Changelog — Template Starter

This file records actual changes on the template branch; it does not claim a product release.

## 2026-12-15 — `agent/ops-optional-language` (not merged or released)
- Made the Ops layer opt-in for new apps and removed preassigned task rows from the generated plan.
- Hardened first initialization so only marked starter memory is removed once; app-owned data, `.ops/`, HTTP-only guidance, and later agent files are preserved.
- Replaced mutable `AppLanguage.code` with an immutable enum, an app-owned controller, `Localizations`, and persisted Arabic/English selection. Failed writes do not change the active language.
- Added regression/unit/widget coverage and updated the language policy and implementation recipe.
- Verification: local template self-test 42/42 and gateway fixture tests 46/46; Lockfile workflow [49460724219](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49460724219) succeeded and produced `pubspec.lock` at bot commit `35b61346fd2add704051fac7d8f25a9848ae65de`. Flutter analyze/tests and Build APK for the final branch head are still pending; no device verification is claimed.
