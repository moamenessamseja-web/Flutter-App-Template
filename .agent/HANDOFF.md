# Handoff — Template

## Release signing (2026-12-17, branch `agent/signing-provision`)
- The permanent key is the one `manager-assistant-ready` already uses (certificate SHA-256 `810e1576…81b5`). Its four secrets were copied sealed into this repository with the gateway's `tools/copy_signing_secrets.py`; the pin is `tool/signer_sha256.txt`.
- New app: provision once with that tool (AGENTS.md, "Release signing"). Never create a new key for it unless the owner asks.
- CI evidence: builds 72 and 73 signed with the pin, versionCode rising. Waiting for the owner's test: install 72, then 73 over it. Merge to `main` only after the owner accepts. Merge the gateway PR with a merge commit: the caller pins a commit of its branch.
- Until this is merged, a push to `main` fails on "Release signing is not configured" only if the secrets are removed; with the secrets in place but no pin on `main`, it fails on "Signer fingerprint is not pinned".
- Apps installed with the old shared debug key (`136966…6233`) must be uninstalled once.

## Earlier work (merged)
- PR #21 (optional Ops, language selection) and PR #23 (release-signing enforcement, two ARM APKs) are merged into `main`.
