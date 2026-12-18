# Implementation State — Flutter App Template

This is starter state for the template repository, not a report about an owner-defined application. A generated app must replace it with app-specific state after receiving its brief. Do not infer a product plan from this file.

## Template baseline
- Repository role: reusable Flutter/Android starter template.
- App-specific product brief: not provided in this template.
- App identity: `app_template` is a placeholder; a generated app selects its identity before its first APK build or installation.
- Optional Ops is not the default for new apps or single-agent work.

## Session checkpoint — 2026-12-15, continued 2026-12-16
- Feature branch: `agent/ops-optional-language`; code and handoff checkpoint `886cbd9a0bae5a9b633775781b6a0f640c498fe4`. Template PR [#21](https://github.com/moamenessamseja-web/Flutter-App-Template/pull/21) is open against `main`; the owner reviews and merges. This work does not merge to `main`.
- The template changes make Ops opt-in, keep generated plans free of preassigned T-01/T-02 tasks, preserve app data and later-created `.agent/` files during initialization, and replace mutable `AppLanguage.code` with an app-owned language controller and persisted Arabic/English selection.
- Lockfile workflow [run 49460724219](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49460724219) succeeded at source SHA `c3b311bb65de6876f70b9812f77fe6593dba0502`; it created bot commit `35b61346fd2add704051fac7d8f25a9848ae65de` containing `pubspec.lock` and `shared_preferences 2.5.6`.
- Regression evidence from the pre-fix checkpoint: [Build APK run 49457327989](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49457327989) failed at SHA `9256b90c7638d7bcb796a841f0a05eb56214002b` on the expected mounted-language RED test: changing mutable `AppLanguage.code` did not update the visible text. This is not a failure of the new implementation and is not a green build.
- Local verification on 2026-12-15: `tool/ci_android_selftest.sh` 42/42; gateway `fixtures/ops/run_tests.sh` 46/46; Dart bracket/YAML sanity and `git diff --check` passed. The completed local suites have not been repeated absent a relevant code change.
- Template PR CI passed all 3 checks on code/handoff SHA `886cbd9a0bae5a9b633775781b6a0f640c498fe4`: [Build APK run 49738633451](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49738633451) (analyze, tests, APK build and artifact upload succeeded), [Script check run 49738632799](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49738632799), and the method/audit check. The corresponding gateway PR [#35](https://github.com/moamenessamseja-web/Flutter-Android-Build/pull/35) passed all 9 checks on SHA `74a842f599d4904f41b4fabb85034219e55a411e`: [Drift check 49739254504](https://github.com/moamenessamseja-web/Flutter-Android-Build/actions/runs/49739254504), [Ops self-test 49739254517](https://github.com/moamenessamseja-web/Flutter-Android-Build/actions/runs/49739254517), and [Smoke test 49739254613](https://github.com/moamenessamseja-web/Flutter-Android-Build/actions/runs/49739254613). These runs include Android analyze/tests and APK builds; they are CI evidence, not owner-device verification.

## Not verified / next
- No app has been installed or exercised on the owner's device. Neither PR has been merged, and no release/tag is claimed.
- This status/handoff update is documentation-only and advances the PR head. Re-check GitHub Actions on the exact current `head_sha` of PR #21 and PR #35 before making any final CI claim; keep both PRs open and unmerged for owner review.
- Do not repeat completed local suites unless code changes or CI identifies a failure.

## 2026-12-17 — release signing (branch `agent/release-signing`)
- Added: caller passes the four ANDROID_* secrets; gateway pinned to the matching branch commit. CI result: see the PR checks.
- Not done: owner keystore never opened (password not supplied), no secrets set, no `tool/signer_sha256.txt`, no device update test.
- Next: owner supplies the password; set secrets; commit the fingerprint; build twice; owner installs one over the other.

## 2026-12-17 — private Release signing and ARM-only APKs
- Feature branch: `agent/release-signing-arm-apks`; template PR [#23](https://github.com/moamenessamseja-web/Flutter-App-Template/pull/23) is open against `main`. Gateway implementation is in PR [#37](https://github.com/moamenessamseja-web/Flutter-Android-Build/pull/37).
- The caller now pins the gateway's private-signing workflow and sets `fixed_debug_keystore: false`, retiring the old shared Debug signer from template app builds. The gateway requires the app's PKCS12 Release keystore and pinned `tool/signer_sha256.txt` on non-PR Release builds. A PR without secrets may build with the runner-generated Debug key for CI only.
- The gateway build is configured to emit exactly two ABI-split APKs: `arm64-v8a` and `armeabi-v7a`; it excludes `x86_64` and FAT APKs. Each filename includes version and build number.
- Added `tools/create_release_keystore.py` in the gateway. It creates/reuses one PKCS12 key outside Git, uploads the four Actions secrets to a target app repo, and writes the signer fingerprint locally for the owner to commit.
- Not verified yet: PR CI for either PR; creation of the permanent private key; GitHub Actions secrets; the app's `tool/signer_sha256.txt`; APK artifact inspection; device installation/update.
- The supplied old signer SHA-256 is the public fixed Debug certificate in the current gateway. A private Release certificate will differ; an installed app using the old Debug certificate must be uninstalled once before its first private Release install. Local app data is lost.
- Next: verify both PRs against their exact head SHAs; provision one permanent key in the template repo using the gateway helper; commit the fingerprint; use that same keystore path for every future app; then verify two consecutive Release builds and install an update on-device.

## 2026-12-17 — template PR CI verification
- Template PR [#23](https://github.com/moamenessamseja-web/Flutter-App-Template/pull/23) built successfully at code/handoff SHA `a98370c6831bbfbfd3be2b18541ecfeac17f5d0c`: [Build APK run 50030458883](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/50030458883) completed green. Agent memory audit passed; Flutter analyze and tests passed; APK build, signer check (PR fallback), and artifact upload passed.
- The run used gateway workflow commit `69937e8a9ad9b920cacf221b4c1b1413e6177919`. It produced exactly two ARM APKs: `app-arm64-v8a-v1.0.0-build1-release.apk` (16 MB, SHA-256 `02e63206e8eb97ce509264b5658c1229ac930a3a6c737cecc0fb6d815d3f40ad`) and `app-armeabi-v7a-v1.0.0-build1-release.apk` (14 MB, SHA-256 `59880ef3bebd13a50619dff8e964a8b21a0cae488eb8609703fba6577b16a9c6`). Artifact `android-apk` was uploaded (15,333,200 bytes).
- This was a PR-only Debug-key fallback, not a private Release signature. The reported signer is the shared public Debug fingerprint `136966601854d1bd1397841d7d5ef10f1145bd8ac71c49f8ac6812857f136233`. No permanent private key, per-repo Actions secrets, or pinned Release signer has been provisioned.
- Not verified: private Release signing, consecutive versionCode/signer continuity with the permanent key, installation/update on the owner's device. Do not install this PR artifact as a production Release update.

## 2026-12-17 — old Debug signer retired from template caller
- Gateway input `fixed_debug_keystore` now defaults to false; both the gateway's ready caller and the app template explicitly set it to false. The old fingerprint remains only for opt-in legacy callers and a gateway smoke-test case, not for new template app builds.
- The already-verified PR artifact from run 50030458883 predates this opt-out and was signed by the old shared Debug key. It remains CI-only and must not be installed as a production update. The next template build will use the runner-generated Debug key for PR fallback, or the private Release key after provisioning.

## 2026-12-17 — permanent key provisioned (branch `agent/signing-provision`)
- Correction of the sections above: PR #23 and gateway PR #37 were merged; the `main` build at `7c537f2` (run 50036408617) failed because no signing secrets existed.
- Decision (owner allowed reusing it): the template uses the same certificate as `manager-assistant-ready`, SHA-256 `810e157600d8b4f8f9465f05398e9283fc0fd83dcc2a758cdd7cfedf328881b5`.
- The four Actions secrets were copied sealed (no plaintext left GitHub) with gateway `tools/copy_signing_secrets.py`; the temporary branch and run in the source repository were deleted.
- Added `tool/signer_sha256.txt`; caller now pins gateway commit `1183ada644af816ec745752db577b7ef06161d1e`, which also reports each APK's versionCode.
- Not verified at the time of this entry: CI signer and versionCode on this branch, install-over-install on the phone.
- CI evidence at `bb40a9e`: build 72 ([run 50051351847](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/50051351847)) and build 73 ([run 50052042636](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/50052042636)) are both signed with `810e1576…81b5`; arm64 versionCode 2072 then 2073 (armv7 1072, 1073). Gateway PR #38 Smoke test and Drift check passed at `57db9b4`.
- Still not verified: install build 73 over build 72 on the owner's phone.

## 2026-12-17 — FAT APK and client/test channels (branch `agent/fat-apk-channels`)
- Owner confirmed the permanent key works: build 75 installed over 74 without uninstalling, signer checked. PR #24 and gateway PR #38 are merged.
- Owner decisions: one FAT APK, ARM ABIs only; file `<app>-build-<N>.apk`, no date; test and client channels instead of debug.
- Gateway change (branch `agent/fat-apk-channels`, commit `f340ac48715631d7551444c514d9ca8e3a30f791`): single APK, `lib/` checked from the file, versionCode = build number + 2000, `channel` input, file naming, annotation with versionCode/abis/minSdk. Caller pins that commit and chooses the channel from the ref.
- Not verified at the time of this entry: CI results, installing the FAT build over build 75, installing the test copy next to the client app.
- CI evidence: gateway Smoke test green (both channels, file names, ARM-only libraries) and Drift check green at `bfef107`. Template builds at `725aa4e`: client build 79 ([run](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/50214119712)) `app-template-build-79.apk`, `com.moamen.app_template`, versionCode 2079, 29 MB, `arm64-v8a,armeabi-v7a`, minSdk 24, signer `810e1576…81b5`; test build 78 ([run](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/50214070702)) `app-template-test-build-78.apk`, `com.moamen.app_template.dev`, versionCode 2078, same libraries and signer.
- Flutter 3.47.9 default minSdk is 24 (Android 7.0): older phones cannot install the app regardless of the FAT APK.
- Still not verified: installing client build 79 over installed build 75 (2075 -> 2079), and the test copy installing next to it.
