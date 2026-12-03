# Probe result (Dola web harness, 2026-12-03)

- PR: `moamenessamseja-web/Flutter-App-Template#10` (throwaway; do not merge; closed after evidence capture)
- Build run: https://github.com/moamenessamseja-web/Flutter-App-Template/actions/runs/47062439861 (pull_request, success)
- Jobs: `android / Build APK (release)` success; `method / Agent memory audit` success (bootstrap notice: memory not initialized)
- `APK ready`: commit=`be381e95` package=`com.moamen.app_template` analyze=`ran` tests=`ran` size=42M signer_sha256=`13696660...f136233`
- Sections exercised (`.agent/HTTP_ONLY.md`): 1a orient (raw GET, 8171 bytes, no token); 2 branch via Git Data; 3 single-file Contents commit; 4 multi-file blobs→tree→commit→ref; 5 PR; 6 watch run and match `head_sha`; 7 `APK ready` annotation read through the API.
- Not done: device install (no device in this sandbox). A freshly generated `zz-dola-probe` repository accepted the generate call (HTTP 201) but its writes returned 403 (fine-grained PAT repository selection); the functional run therefore used this authorized throwaway branch.
