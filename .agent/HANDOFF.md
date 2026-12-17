# Handoff — Template feature branch

## Current task — release signing and ARM APKs (2026-12-17)
- Branch: `agent/release-signing-arm-apks`.
- Template PR [#23](https://github.com/moamenessamseja-web/Flutter-App-Template/pull/23); gateway PR [#37](https://github.com/moamenessamseja-web/Flutter-Android-Build/pull/37). Both are open and unmerged.
- Template caller pins gateway workflow commit `a4d9b4fa647839c9ca1c958cd9a6fd0547aa8f83`.
- Template PR CI passed: [Build APK run 50030458883](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/50030458883) at SHA `a98370c6831bbfbfd3be2b18541ecfeac17f5d0c`; method audit, analyze, tests, two-ABI build, signer guard, and artifact upload succeeded.
- The uploaded APKs from that run were signed by the old shared Debug key (16 MB arm64-v8a, 14 MB armeabi-v7a); do NOT install them as a production Release update. The latest caller revision now sets `fixed_debug_keystore: false`, so new PR builds no longer use that old signer. No permanent private key, secrets, or signer pin exists yet.
- Build target: exactly `arm64-v8a` + `armeabi-v7a`, no x86_64/FAT; filenames include version/build.
- Next: gateway smoke test must pass; provision the permanent PKCS12 key and secrets; commit `tool/signer_sha256.txt`; rebuild and verify signer stability; then owner tests update install on device.
- Important: the old fingerprint is the shared public Debug key. Switching an installed app from it to the new private Release key requires one uninstall and loses local data.


## Current trust point
- Branch: `agent/ops-optional-language`; code/CI checkpoint: `886cbd9a0bae5a9b633775781b6a0f640c498fe4`.
- Template PR [#21](https://github.com/moamenessamseja-web/Flutter-App-Template/pull/21) is open against `main`; leave it unmerged for the owner.
- Lockfile workflow [49460724219](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49460724219) succeeded and added `pubspec.lock` with `shared_preferences 2.5.6`.
- Do **not** treat the earlier failed Build APK run [49457327989](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49457327989) at `9256b90c7638d7bcb796a841f0a05eb56214002b` as a failure of the implementation: it was the expected RED regression checkpoint for the old mutable language state.

## What is in the branch
- Ops is optional; template initialization preserves existing app data and later agent memory and removes only marked starter memory once.
- Language selection is app-owned, Arabic/English, reactive while mounted, and persisted before the UI is notified; a failed write keeps the previous selection.
- Gateway plan/task initialization no longer seeds a ready task in a new app.

## Verification boundary and next action
- Local shell fixtures: template 42/42 and gateway 46/46; these completed suites were not repeated without a relevant code change.
- Template PR CI passed all 3 checks on `886cbd9a0bae5a9b633775781b6a0f640c498fe4`: [Build APK 49738633451](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49738633451) succeeded through analyze, tests, APK build and artifact upload; [Script check 49738632799](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49738632799) and method/audit passed.
- Gateway PR [#35](https://github.com/moamenessamseja-web/Flutter-Android-Build/pull/35) passed all 9 checks at SHA `74a842f599d4904f41b4fabb85034219e55a411e`, including Drift check, Ops self-test, and Smoke test. See the implementation state for run links.
- These are GitHub CI results; no owner-device install/test is claimed. A documentation-only state update advances the PR heads, so verify Actions against the exact current PR `head_sha` before reporting final status.

Keep the feature branch and both PRs available for owner review. Do not repeat the completed local suites unless code changes or CI identifies a failure; do not merge.

## 2026-12-17 — release signing (branch `agent/release-signing`)
- Added: caller passes the four ANDROID_* secrets; gateway pinned to the matching branch commit. CI result: see the PR checks.
- Not done: owner keystore never opened (password not supplied), no secrets set, no `tool/signer_sha256.txt`, no device update test.
- Next: owner supplies the password; set secrets; commit the fingerprint; build twice; owner installs one over the other.
- Old Debug signer retirement is encoded in the latest caller revision: `fixed_debug_keystore: false`; the old key remains opt-in only in the gateway for legacy callers.
