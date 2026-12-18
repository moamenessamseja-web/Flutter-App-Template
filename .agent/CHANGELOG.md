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

## 2026-12-17 — private Release signing and compact ARM APKs (PR #23; not merged)
- Updated the template caller to use the gateway's private Release signing enforcement.
- Gateway build output is configured for exactly two ARM ABIs (`arm64-v8a`, `armeabi-v7a`) with version/build-number filenames; x86_64 and universal/FAT APKs are excluded.
- Added a gateway helper to create/reuse one permanent PKCS12 key, provision GitHub Actions secrets per app repository, and write the pinned certificate fingerprint locally.
- Template PR [#23](https://github.com/moamenessamseja-web/Flutter-App-Template/pull/23) and gateway PR [#37](https://github.com/moamenessamseja-web/Flutter-Android-Build/pull/37) are open. CI and private-key provisioning are not yet verified. No device test is claimed.

## 2026-12-17 — PR CI verification
- Template PR #23 Build APK run [50030458883](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/50030458883) passed agent audit, analyze, tests, two-ABI APK build, signer guard, and artifact upload at SHA `a98370c6831bbfbfd3be2b18541ecfeac17f5d0c`.
- Artifact contains `app-arm64-v8a-v1.0.0-build1-release.apk` (16 MB) and `app-armeabi-v7a-v1.0.0-build1-release.apk` (14 MB). This PR build used the public Debug key as a CI-only fallback; private Release signing and device installation remain unverified.

## 2026-12-17 — retire old Debug signer in template
- Set `fixed_debug_keystore: false` in both gateway and app-template callers; the gateway default is now false. The old shared Debug signer is no longer used by new template app builds. It remains only as an explicit legacy opt-in and in its smoke-test assertion.

## 2026-12-17 — permanent release key (branch `agent/signing-provision`, not merged)
- Pinned the owner's certificate in `tool/signer_sha256.txt`; set the four signing secrets on this repository.
- Caller pins gateway `1183ada`; docs now describe one provisioning command for new apps.
- CI green: builds 72 and 73 carry the pinned certificate with rising versionCode. No device test yet.

## 2026-12-17 — FAT APK and channels (branch `agent/fat-apk-channels`, not merged)
- Caller pins gateway `f340ac4`; `channel` chosen from the ref (main = client, others = test) with a manual override.
- AGENTS.md and README.ar.md describe the new file name and the two channels.
- CI green: client build 79 (versionCode 2079) and test build 78 (`.dev`), 29 MB each, signed with the pinned certificate. Not merged; no phone test yet.
