# Flutter App Template

[العربية](README.ar.md) · A template for new Flutter/Android apps, built entirely through CI — no local SDK needed.
Everything reusable (build workflow, agent rules, skills, scripts) lives in the gateway: [Flutter-Android-Build](https://github.com/moamenessamseja-web/Flutter-Android-Build).

## What you get
- A minimal layered app: `lib/domain`, `lib/data`, `lib/ui`; an Arabic/English strings table; RTL by default; tests.
- `Build APK` on every pull request (through the gateway): analyze + tests + a release APK in the run's Artifacts.
- Optional Ops coordination can be added by an app owner; this template ships no `.ops/` history or required Ops workflow.
- `tool/rename_app.sh` (identity and one-time cleanup of template-owned starter memory), `tool/ci_android.sh` (launcher label, optional native features), `docs/RECIPES.md` (proven plugin versions).

## New app in six steps (phone browser, desktop mode)
1. **Use this template** → create the repository.
2. Set identity before any build/install: run `bash tool/rename_app.sh <package_name> "<Launcher label>" [--org com.example]` from Termux/a bash seat, or use the `Initialize App` workflow on a feature branch when the seat is HTTP-only. Both paths run the same script; it does not create or reset `.ops/`. Later package/applicationId changes are refused unless the bash script is called with `--allow-application-id-change`; changing identity after installation is discouraged.
3. Give an agent the idea. It reads `AGENTS.md`, and `LANGUAGE_POLICY.md` (human-facing files are written in Arabic).
4. The agent works on a feature branch and opens a PR. Ops cards and an Ops contract gate are optional and are not required by this template.
5. CI runs `Build APK` (including the PR method check) and `Script check` independently of Ops.
6. Run page → **Artifacts → android-apk** → unzip → install. The applicationId is fixed after the first install.

## Rules that matter
- `android/` is not committed: CI generates it, then `tool/ci_android.sh` customises it (verified, idempotent injections).
- `build-apk.yml` follows the gateway's template copy (drift-checked byte by byte). Ops is opt-in and no Ops workflow or seat system is included here.
- Human-facing files are Arabic (`LANGUAGE_POLICY.md`); `README.md` stays the English canonical copy.

License: MIT (`LICENSE`).

## Release signing
The owner's permanent certificate is pinned in `tool/signer_sha256.txt`, so every app generated from this template expects the same key. Once per new app, from a clone of the gateway: `GH_TOKEN=... python3 tools/copy_signing_secrets.py OWNER/manager-assistant-ready OWNER/APP`. Updates then install over old versions as long as the applicationId and the `build-apk.yml` file name stay unchanged. Details: gateway README section 7b.
