# PLAN - Flutter-App-Template (ops layer wave)

## Goal
Every new app generated from this template starts with the coordination layer already in place:
so the owner can hand a task to any of his free AI accounts, read the queue from the phone, and
never lose work when a seat runs out of credits in the middle of a task.

## Scope
- In scope: the `.ops/` layer (PLAN, cards, ledger, seats, frozen paths), the CI that enforces it
  (the contract gate on pull requests, the ledger after every merge), and the seat registry.
- Out of scope: the Flutter code itself (the spine and the recipes stay as they are), the gateway
  internals (they live in Flutter-Android-Build), release signing, branch protection.

## Phases and the task graph
| Task | Title | Depends on | Tier | Lane | CI cycles |
|---|---|---|---|---|---|
| T-01 | Ship the ops layer with every new app | - | A | `.ops/**`, `.github/workflows/ops.yml`, `AGENTS.md` | 2 |
| T-02 | Run the first real card in a real app | T-01 | A | the app repository | 2 |

## CI budget
Two cycles per task. The gate and the ledger are seconds-long python jobs; the APK build of the
caller workflow is the expensive part and it is unchanged by this wave.

## Decisions
| Decision | Why | Frozen? |
|---|---|---|
| The gateway holds the scripts and the reusable workflows; the app holds the state | one implementation, many apps, no duplication | yes |
| The ledger is written by CI only | one writer, zero merge conflicts, no manual bookkeeping | yes |
| The template pins the released gateway tag (`v1.2.0`) | the repo convention pins a released gateway ref, never `main` | yes |
| The ledger is published on the `ops-ledger` branch, not committed to `main` | the default branch is protected: a CI push to `main` is rejected with `GH006`; the cards stay the source of truth | yes |