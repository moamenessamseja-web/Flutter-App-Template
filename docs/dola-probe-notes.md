# Dola harness measured facts (2026-12-03)

- Harness: Dola web. Tools used: Bash tool (POSIX shell), file Read/Write tools, Python `urllib` / `curl` for authenticated HTTP.
- `git` 2.34.1 exists in the sandbox; this probe deliberately ran REST-only to exercise the HTTP_ONLY fallback path.
- No Flutter/Dart SDK locally; compilation happens in GitHub Actions (CI-only, per project decision).
- Network: `api.github.com` 200 with Bearer; `raw.githubusercontent.com` / `codeload.github.com` reachable (301 redirects).
- Token: read from the environment as `GH_TOKEN`, sent only as a transient `Authorization: Bearer` header; never written to a file, commit, message body, or log.
- Minimum contract (harness-tools.md §7): read files yes; write files yes; authenticated HTTPS to api.github.com yes.
- Limitation found: fine-grained PAT selected-repositories scope returns 403 on Contents/Git Data writes to a newly generated repo until that repo is added to the token (or the token uses All repositories).
