# Template implementation inventory

This file describes the reusable template only; generated applications must replace it with their own inventory.

| Item | Status | Evidence / boundary |
|---|---|---|
| App identity bootstrap and non-destructive re-initialization | CI-verified, awaiting owner review | Local template self-test: 42/42. Template PR #21 Build APK passed input checks, analyze, tests, build, and artifact upload at SHA `886cbd9a0bae5a9b633775781b6a0f640c498fe4` ([run 49738633451](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49738633451)). |
| Optional Ops and removal of sample task queue | CI-verified, awaiting owner review | Template and gateway local fixtures: 42/42 and 46/46. Template PR #21 and gateway PR #35 checks passed at their recorded code heads; Gateway includes passing Ops self-test, Drift check, and Smoke test. |
| Per-app Arabic/English language selection and persisted preference | CI-verified, awaiting owner review | Controller/localization tests, Flutter analyze, tests, and APK build passed in Build APK run 49738633451. No owner-device test is claimed. |
| New-app agent entry path through the Flutter gateway | CI-verified, awaiting owner review | Startup, brief, memory, feature-branch, PR, and optional-Ops guidance is documented on the gateway branch; Drift check and all gateway PR checks passed at code checkpoint `74a842f599d4904f41b4fabb85034219e55a411e`. |

The CI evidence above is tied to the recorded code/handoff SHAs. Documentation-only state updates advance PR heads and require checking Actions at the exact latest `head_sha`. No device verification, merge, or release is claimed.
| Private Release signing and pinned signer enforcement | Implemented, not yet verified | Template PR #23 uses gateway PR #37; PR CI passed. The template caller now opts out of the old fixed Debug signer. No permanent keystore, Actions secrets, or `tool/signer_sha256.txt` has been provisioned. |
| Compact versioned ARM APK outputs (arm64-v8a + armeabi-v7a only) | CI-verified, awaiting owner review | Template PR #23 Build APK run 50030458883 produced exactly two APKs: arm64-v8a 16 MB and armeabi-v7a 14 MB, with version/build in filenames; no x86_64/FAT output. |
