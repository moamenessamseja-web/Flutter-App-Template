# Implementation State — Flutter App Template

This is starter state for the template repository, not a report about an owner-defined application. A generated app must replace it with app-specific state after receiving its brief. Do not infer a product plan from this file.

## Template baseline
- Repository role: reusable Flutter/Android starter template.
- App-specific product brief: not provided in this template.
- App identity: `app_template` is a placeholder; a generated app selects its identity before its first APK build or installation.
- Optional Ops is not the default for new apps or single-agent work.

## Session checkpoint — 2026-12-15, continued 2026-12-16
- Feature branch: `agent/ops-optional-language`; implementation/lockfile checkpoint: `35b61346fd2add704051fac7d8f25a9848ae65de` (`chore(ci): commit pubspec.lock`, authored by `github-actions[bot]`). This commit records the state/handoff before PR creation. The owner reviews and merges; this work does not merge to `main`.
- The template changes make Ops opt-in, keep generated plans free of preassigned T-01/T-02 tasks, preserve app data and later-created `.agent/` files during initialization, and replace mutable `AppLanguage.code` with an app-owned language controller and persisted Arabic/English selection.
- Lockfile workflow [run 49460724219](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49460724219) succeeded at source SHA `c3b311bb65de6876f70b9812f77fe6593dba0502`; it created bot commit `35b61346fd2add704051fac7d8f25a9848ae65de` containing `pubspec.lock` and `shared_preferences 2.5.6`.
- Regression evidence from the pre-fix checkpoint: [Build APK run 49457327989](https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/49457327989) failed at SHA `9256b90c7638d7bcb796a841f0a05eb56214002b` on the expected mounted-language RED test: changing mutable `AppLanguage.code` did not update the visible text. This is not a failure of the new implementation and is not a green build.
- Local verification on 2026-12-15: `tool/ci_android_selftest.sh` 42/42; gateway `fixtures/ops/run_tests.sh` 46/46; Dart bracket/YAML sanity and `git diff --check` passed. The later Lockfile bot commit changed only `pubspec.lock`; these completed suites have not been repeated, and need not be repeated without a code change. PR CI remains the compiler and APK judge.

## Not verified / next
- Flutter analyze, Flutter/widget tests, and Build APK for the final branch tip have not yet run; there is no APK artifact, no device test, and no PR yet.
- Local checks were completed on 2026-12-15 and the intervening code change was the Lockfile-only bot commit; do not repeat completed suites absent a code change or CI failure. After pushing this handoff/docs commit, open separate PRs for the template and gateway. Check that Actions `head_sha` matches each intended PR head. Do not merge; the owner reviews and merges.
