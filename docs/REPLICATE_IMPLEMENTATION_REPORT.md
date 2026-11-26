# Replicate Implementation Report

## Executive Summary

Native prediction lifecycle package for Replicate: create, inspect, cancel,
and preserve model outputs and status data.

## Official API Evidence

- https://replicate.com/docs/reference/http
- https://replicate.com/docs/topics/predictions/predictions
- https://replicate.com/docs/reference/http#predictions.create

## Evidence Date

2026-11-26.

## Protocol Classification

PREDICTION/JOB PLATFORM, MEDIA INFERENCE PLATFORM.

## Native Center of Gravity

A prediction lifecycle, including model/version selection, optional synchronous
wait, status, output, error, and cancellation.

## Native API Coverage

Create predictions through version, official-model, or deployment routes. Inspect or cancel a prediction and list models and deployments.

## AI SDK Applicability Matrix

| Operation | Classification |
|---|---|
| Prediction lifecycle | NATIVE ONLY |
| Media generation | NATIVE ONLY |
| Chat | NATIVE ONLY / not claimed |

## Public Exports

`create_client`, `create_prediction`, `get_prediction`, `cancel_prediction`,
`list_models`, and `list_deployments`.

## Kujo Requirement

Kujo `>= 1.2.0` for native redirect, destination, DNS, and read-size controls.

## Dependencies

No AI SDK dependency; no meaningful stable normalized chat operation is claimed.

## Authentication and Security

`REPLICATE_API_TOKEN` authenticates requests to the pinned HTTPS origin. The transport rejects redirects and private addresses, pins DNS, bounds JSON, and masks the configured token in response strings and error data. Output URLs are returned as references and never fetched
automatically.

## Async/Job Lifecycle

Create, get/status, cancel, and optional `Prefer: wait` are represented without
an uncontrolled polling loop.

## Streaming / Tools / Structured Output / Embeddings

Not claimed in this release.

## Tests

Deterministic tests cover native routes, lifecycle verbs, wait headers, transport policy, credential handling, invalid response shapes, and UTF-8 byte limits. `scripts/release_quality_gate.sh` is the blocking offline gate.

## Clean-Room Install / Installed Consumer Smoke

The immutable v0.1.0 tag is retained for reproducibility. The offline installed-consumer smoke exercises the root import and deterministic prediction from a fresh Kennel consumer.

## Live Validation

The audit used credential-free fixtures and disabled network access during test execution.

## AI SDK Changes / Kujo Changes / Kennel Changes

None.

## Contract Conformance

See `REPLICATE_PROVIDER_PACKAGE_CONFORMANCE.md`.

## Limitations

No arbitrary output downloading, webhook management, or generic chat adapter is
included. These boundaries preserve Replicate's native mental model.
