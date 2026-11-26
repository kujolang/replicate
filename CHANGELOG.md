# Changelog

## Unreleased

- Use native official-model and deployment prediction endpoints and keep wait controls in the HTTP header.
- Pin the HTTPS origin and DNS, disable redirects, bound JSON to 1 MiB, and redact credentials in error payloads.
- Require Kujo 1.2.0 for the native request policies.

## 0.1.0 - 2026-08-27

- Initial native Replicate prediction lifecycle client.
