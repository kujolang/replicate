# Agent Guidance

- Public native entrypoint: `src/replicate.kujo`.
- Replicate predictions are the native center; do not normalize jobs or media into chat.
- Keep token redaction, approved-host validation, bounded polling, and output URL references intact.
- Fixtures are deterministic and credential-free; run the release gate before release.
- Contract evidence is in `docs/REPLICATE_PROVIDER_PACKAGE_CONFORMANCE.md`.
