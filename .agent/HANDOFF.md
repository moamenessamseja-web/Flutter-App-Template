# Handoff — Template

## FAT APK and channels (2026-12-17, branch `agent/fat-apk-channels`, gateway branch of the same name)
- Owner decisions: one FAT APK (`arm64-v8a` + `armeabi-v7a`, no `x86_64`) named `<app>-build-<N>.apk`, no date; two channels, `client` (from `main`) and `test` (`.dev` applicationId, label suffix), both release mode and signed with the permanent key (cert `810e1576…81b5`). The owner approved and delegated the remaining choices.
- versionCode = build number + 2000: an installed split arm64 build 75 has versionCode 2075, a plain FAT number would be refused.
- CI-verified (client build 79, test build 78; see IMPLEMENTATION_STATE). Waiting for the owner's phone test (client 79 over installed 75; test copy next to it), then merge: gateway PR first (merge commit, the caller pins a commit of its branch), then this PR. Until the gateway PR is merged the pinned commit stays reachable through its branch.
- Other apps (`be-tak`, `note--book-`, `control-room`, `cafe-manager` on `v1.1.1`; `addadi` on `v1.0.0`) are untouched.

## Earlier work (merged)
- Permanent release key provisioned and pinned (PR #24), release signing and pin enforcement (PR #23), optional Ops (PR #21). A new app needs `tools/copy_signing_secrets.py` once (AGENTS.md, "Release signing").
