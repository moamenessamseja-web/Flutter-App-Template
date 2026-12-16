# Agent memory index

This directory contains repository-specific memory and operating context. Read the project-level `AGENTS.md` first, then use the files below as applicable.

- `BRIEF.md` — explicitly marks product scope as unprovided in the template; replace it only with the owner's approved brief.
- `IMPLEMENTATION_STATE.md` — template baseline, not a claim about an initialized app.
- `HANDOFF.md` — current handoff status and guidance for replacing it with evidenced app work.
- `CHANGELOG.md` — template-to-app change history handoff.
- `implementation.md` — starter inventory using the standard implementation statuses.
- `HTTP_ONLY.md` — full fallback profile for a session with HTTP access but no shell or git; preserve this file when initializing an app.

The five starter memory files above are template-owned and are removed once by `tool/rename_app.sh` when `.agent/.template-memory` is present and the original package name is `app_template`. Files created later by an agent are not removed by that cleanup.
