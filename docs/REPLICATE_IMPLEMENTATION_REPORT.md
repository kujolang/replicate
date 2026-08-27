# Replicate Implementation Report

## Executive Summary

Native prediction lifecycle package for Replicate: create, inspect, cancel,
and preserve model outputs and status data.

## Official API Evidence

- https://replicate.com/docs/reference/http
- https://replicate.com/docs/topics/predictions/predictions
- https://replicate.com/docs/reference/http#predictions.create

## Evidence Date

2026-08-27.

## Protocol Classification

PREDICTION/JOB PLATFORM, MEDIA INFERENCE PLATFORM.

## Native Center of Gravity

A prediction lifecycle, including model/version selection, optional synchronous
wait, status, output, error, and cancellation.

## Native API Coverage

Create, get, cancel predictions, list models, and list deployments.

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

Kujo `>= 1.0.2`.

## Dependencies

No AI SDK dependency; no meaningful stable normalized chat operation is claimed.

## Authentication and Security

`REPLICATE_API_TOKEN` is Bearer authentication to `api.replicate.com` only.
Embedded credentials, remote HTTP, unexpected hosts, and secret leakage are
blocked or redacted. Output URLs are returned as references and never fetched
automatically.

## Async/Job Lifecycle

Create, get/status, cancel, and optional `Prefer: wait` are represented without
an uncontrolled polling loop.

## Streaming / Tools / Structured Output / Embeddings

Not claimed in this release.

## Tests

Three deterministic native tests cover request shape, lifecycle paths, and host
validation. `scripts/release_quality_gate.sh` is the blocking offline gate.

## Clean-Room Install / Installed Consumer Smoke

PASS — immutable v0.1.0 distribution, lockfile installation/reinstallation,
manifest validation, and root client import were verified from a fresh project
with `KUJO_MODULE_PATH` unset.

## Live Validation

SKIPPED — credentials/environment unavailable.

## AI SDK Changes / Kujo Changes / Kennel Changes

None.

## Contract Conformance

See `REPLICATE_PROVIDER_PACKAGE_CONFORMANCE.md`.

## Limitations

No arbitrary output downloading, webhook management, or generic chat adapter is
included. These boundaries preserve Replicate's native mental model.
