# zz-dola-probe (branch run in Flutter-App-Template)

Standard probe of the **Dola web harness** against `.agent/HTTP_ONLY.md` (2026-12-03).
The fresh `zz-dola-probe` repository was generated successfully (POST /generate, HTTP 201), but writes to it
returned 403 because this fine-grained PAT's repository selection does not include brand-new repos;
the functional probe therefore ran on this throwaway branch of an authorized repo. Do not merge.

Exercised REST-only: orient (raw GET) -> branch (Git Data ref) -> this single-file commit (Contents PUT)
-> multi-file commit (blobs/tree/commit/ref) -> Pull Request. Build/watch/annotation read in the follow-up commit.
