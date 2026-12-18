# Agent instructions

**Language policy first:** every human-facing file (README.ar.md, `.ops/PLAN.md`, `.ops/README.md`, the prose of task cards, any new non-technical file — even four lines) is written in **Arabic**. Read `LANGUAGE_POLICY.md`; the `Script check` job enforces it on every PR. Technical files (code, scripts, configs, AGENTS.md, `.agent/**`, RECIPES, commit messages, the English README.md) stay English.

Before any work in this repository, use the central engineering gateway:
1. `git clone --depth 1 https://github.com/moamenessamseja-web/Flutter-Android-Build.git "${TMPDIR:-/tmp}/gateway"` — on Android/Termux there is no `/tmp`; `$TMPDIR` is the writable temp dir. Below, `$GW` is that directory.
2. Read `$GW/.agent/README.md` as the gateway index, then read **Engineering in Charge** fully before any code work, and read `$GW/.agent/RUN.md` for delivery.
3. Activate the matching central skills from `$GW/.skills/` — do not skip them:
   - `engineer-in-charge/SKILL.md`: **always first**, for every code/project task.
   - `flutter-ci-engineering/SKILL.md`: every Flutter/Android build, analyzer, test, APK, CI, workflow, handoff or release task.
   - `design/SKILL.md` and `design/DESIGN.md`: any UI, UX, navigation, RTL/LTR, visual hierarchy, component or Flutter screen work.
   - `agent-orchestration/SKILL.md`: any seats, `.ops/`, task cards, ledger, lanes, probes, cooldowns, failover or multi-agent work.
   Read the references those skills point to when the task needs them. The skills are centralized in the gateway; do not assume they are copied into the app clone.
4. This repository's own memory is in `.agent/`; read its index and applicable files after the gateway. Preserve `.agent/HTTP_ONLY.md` when updating the memory index.
5. Never assume this project has the same architecture as another one; inspect it first.

## If your harness has no bash/git
Follow the **complete** `.agent/HTTP_ONLY.md` profile instead. It is the HTTP REST equivalent for orientation, read, branch, multi-file commit, PR, CI polling, artifacts and stop gate; do not improvise a different write path. No git? Fetch the gateway files directly (no token, public repo):
`https://raw.githubusercontent.com/moamenessamseja-web/Flutter-Android-Build/main/<path>`
Start with `.agent/README.md`, then `.agent/ACCESS.md`, then `.agent/HTTP_ONLY.md`.
You cannot run the gate scripts in that mode; HTTP_ONLY.md defines the API equivalents. A harness without bash/git is an architect or reviewer seat: it gets the card text pasted in and answers with text; a writer seat does the git work.

## Facts to respect in every target repository
- `.github/workflows/build-apk.yml` calls the gateway's reusable workflow. Keep the Flutter version pinned.
- The `build-apk.yml` gateway pin matches the gateway's template copy byte by byte (drift-checked; currently v1.1.1). Ops is optional and this template does not pin or require an Ops workflow.
- Commit `pubspec.lock` if it exists (the pub cache key uses its hash). If it does not exist yet: dispatch the `Lockfile` dispatcher on this branch (Actions → Lockfile; it commits `pubspec.lock` and refuses `main`), or pin exact versions from the `Resolved dependencies` annotation of a green build.
- Choose the applicationId from the pubspec `name` and `--org` before installing the first APK. The initializer refuses a later identity change unless explicitly overridden; even with that override, an installed app may need to be uninstalled before the new identity can be installed.
- Work on a feature branch (for example, `agent/<task>`), open a PR with the agent's own PAT (a PR opened with `GITHUB_TOKEN` does not start CI; a human PR from the web UI always does). Merge to `main` only after the applicable CI is green and the owner accepts.

## Facts of this repository (generated from Flutter-App-Template)
- **First step for a new app: choose identity before any APK build/install.** With bash, run `bash tool/rename_app.sh <package_name> "<Launcher label>" [--org com.example]`. Without bash/git, create a feature branch and dispatch `.github/workflows/initialize-app.yml` with `package_name`, `launcher_label` and `org`; the full API sequence is in `.agent/HTTP_ONLY.md`. Both paths run the same validated script and update the package name, imports, docs and launcher label. On first initialization from `app_template`, it removes only template-owned `.agent/` starter files listed in `.agent/.template-memory`, once; it preserves `.agent/HTTP_ONLY.md`, other agent files and any `.ops/` data. Later package/applicationId changes are refused by default; `--allow-application-id-change` is an explicit script-only override and is not recommended after an APK has been installed. Ask the owner for the package name and launcher label; do not guess.
- `android/` is NOT committed: the central workflow generates it on every build (`flutter create --platforms=android --project-name <pubspec name> --org <org>`), then `tool/ci_android.sh` applies `tool/android_label.txt` and the features listed in `tool/android_features.txt` (available: `notifications`). Native changes go through that script — `bash tool/ci_android_selftest.sh` dry-runs it on mock fixtures in seconds (the `Script check` job runs it on every PR).
- Layers: `lib/domain` (pure Dart, no Flutter imports), `lib/data` (storage behind an interface), `lib/ui` (Arabic/English `Localizations`, widgets). Read text with `S.of(context).hello`, never from a mutable global; non-const getters are required.
- Tests: `python3 $GW/.skills/engineer-in-charge/scripts/pure_dart_tests.py .` runs the pure ones in seconds on Linux/macOS. There is no official Dart SDK for Android: on a phone, tests run in CI (or under proot-distro). Widget/plugin tests run only in CI.
- Flutter is pinned in `.github/workflows/build-apk.yml` (3.47.9). Proven plugin versions and the storage/notification/export/language recipes: `docs/RECIPES.md`. The reference app is `moamenessamseja-web/addadi` (tag `phase2-paused-2026-11-16`).
- `.agent/HTTP_ONLY.md` is the template's HTTP-only fallback profile. Preserve it when updating agent memory and keep its initialization guidance consistent with the bash path.

## Optional Ops coordination
This template does not ship `.ops/` task cards or an Ops CI workflow. Ops is an optional coordination layer, not a prerequisite for app work or pull requests. If the owner chooses to use it in a generated app, add and configure the desired `.ops/` state and workflow explicitly; do not assume an Ops task card, ledger, seat, or contract gate exists. The regular Build APK workflow (including its pull-request method check) and Script check remain independent of Ops.

## Release signing
The permanent key is already chosen and its certificate is pinned in `tool/signer_sha256.txt` (inherited by every generated app). Once per new app, before the first build on `main`:
`GH_TOKEN=... python3 $GW/tools/copy_signing_secrets.py moamenessamseja-web/manager-assistant-ready moamenessamseja-web/<app>`
Only the token is needed: the key moves sealed between the two repositories. Do not generate a new key, do not edit the pin, do not change applicationId or rename `build-apk.yml` after the first install. Gateway README section 7b has the recovery path from the `.p12` backup.

## Build output and channels
One FAT APK (`arm64-v8a` + `armeabi-v7a`) named `<app>-build-<N>.apk`; the owner decided: no date, no per-ABI files, no `x86_64`. `main` builds the `client` channel (the app users get). Every other branch and pull request builds the `test` channel: applicationId + `.dev`, label + ` (تجربة)`, file `<app>-test-build-<N>.apk`, installs next to the client app. Run the workflow by hand and pick `client` to get a client build from a branch. Both channels use the private release key, never a Debug key. versionCode is the build number + 2000 (set by the gateway; do not pass `--build-number`).
