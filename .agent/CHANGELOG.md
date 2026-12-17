# Changelog — Template Starter

This file records actual changes on the template branch; it does not claim a product release.

## 2026-12-15/16 — `agent/ops-optional-language` (PR open, not merged or released)
- Made the Ops layer opt-in for new apps and removed preassigned task rows from the generated plan.
- Hardened first initialization so only marked starter memory is removed once; app-owned data, `.ops/`, HTTP-only guidance, and later agent files are preserved.
- Replaced mutable `AppLanguage.code` with an immutable enum, an app-owned controller, `Localizations`, and persisted Arabic/English selection. Failed writes do not change the active language.
- Added regression/unit/widget coverage and updated the language policy and implementation recipe.
- Template PR [#21](https://github.com/moamenessamseja-web/Flutter-App-Template/pull/21) is open for owner review. Local template self-test: 42/42. Build APK CI [run 49738633451](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49738633451) passed analyze, tests, APK build, and artifact upload on code/handoff SHA `886cbd9a0bae5a9b633775781b6a0f640c498fe4`; Script check [49738632799](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49738632799) passed. No owner-device verification is claimed.
- Lockfile workflow [49460724219](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49460724219) succeeded and produced `pubspec.lock` at bot commit `35b61346fd2add704051fac7d8f25a9848ae65de`. The earlier Build APK RED run [49457327989](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49457327989) is only the expected pre-fix regression checkpoint, not a failure of this implementation.

## 2026-12-17 — release signing (branch `agent/release-signing`)
- Added: caller passes the four ANDROID_* secrets; gateway pinned to the matching branch commit. CI result: see the PR checks.
- Not done: owner keystore never opened (password not supplied), no secrets set, no `tool/signer_sha256.txt`, no device update test.
- Next: owner supplies the password; set secrets; commit the fingerprint; build twice; owner installs one over the other.
