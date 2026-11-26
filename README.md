# Replicate Provider for Kujo

[![Version](https://img.shields.io/badge/version-0.1.0-black)](https://github.com/kujolang/replicate/tree/v0.1.0)
[![License](https://img.shields.io/badge/license-MIT-black)](LICENSE)
[![built with Kujo](https://img.shields.io/badge/built%20with-Kujo-black)](https://github.com/kujolang/kujo)

Native Replicate prediction lifecycle client for Kujo. Create, inspect, cancel,
and synchronously wait for model predictions while preserving provider output
and file references.

## Install

Use the standalone Kennel package manager. [Kennel](https://github.com/kujolang/kennel)

```bash
kennel add github:kujolang/replicate@v0.1.0
kennel install
```

This checkout requires Kujo 1.2.0 or later for transport-level redirect and
response limits. To install this checkout in a consumer project, use
`kennel add file:/path/to/replicate --alias replicate`. The
`v0.1.0` tag remains available for reproduction with its original runtime
requirements.

## Quick start

```kujo
from replicate import create_client, create_prediction

client := create_client({
    "model": "black-forest-labs/flux-schnell",
})

prediction := create_prediction(client, {
    "input": {
        "prompt": "A monochrome Kujo mascot",
    },
})

if prediction["ok"] {
    print(prediction["data"]["status"])
} else {
    print(prediction["message"])
}
```

## Native Provider API

Replicate's center of gravity is a prediction, not chat. Use model/version
references, deployment paths, `Prefer: wait`, status polling, cancellation, and
native output values directly.

```kujo
from replicate import create_client, create_prediction, get_prediction, cancel_prediction

client := create_client({
    "token": env("REPLICATE_API_TOKEN"),
    "model": "owner/model",
})

created := create_prediction(client, {
    "input": {
        "prompt": "A clean developer tool icon",
    },
    "wait": true,
})

prediction_id := created["data"]["id"]
status := get_prediction(client, prediction_id)
cancelled := cancel_prediction(client, prediction_id)
```

`create_prediction`, `get_prediction`, `cancel_prediction`, `list_models`, and
`list_deployments` preserve native status, output, error, timestamps, and URLs.
The package does not automatically download arbitrary output URLs.

## AI SDK integration

Prediction jobs and media generation have no stable one-to-one AI SDK chat
semantic, so this release intentionally exposes no AI SDK provider factory.
Use the native lifecycle API; a future AI SDK operation will be added only when
the semantic contract is explicit.

## Authentication and security

Set `REPLICATE_API_TOKEN`. Credentials are sent only to
the approved `https://api.replicate.com` origin. Requests disable redirects,
reject private network destinations, and pin DNS for the connection. JSON
requests and responses are limited to 1 MiB. A configured token is masked in
response strings, including nested error data.

## Testing and docs

```bash
bash scripts/release_quality_gate.sh
```

Default tests are deterministic and credential-free. See [`docs/`](docs/) for
the implementation report and Contract v1 conformance evidence.
