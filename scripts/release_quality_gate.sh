#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
KUJO_BIN="${KUJO_BIN:-$(command -v kujo)}"
cd "$ROOT"
"$KUJO_BIN" check replicate.kujo
"$KUJO_BIN" check src/replicate.kujo
"$KUJO_BIN" check examples/quickstart.kujo
"$KUJO_BIN" test-run tests/native_tests.kujo --untrusted --allow-fs-read
echo "Replicate offline release gate: PASS"

# Missing credentials must produce a controlled failure before reading response data.
status=0
output="$(env -i "$KUJO_BIN" run --allow-env-read --allow-fs-read examples/quickstart.kujo 2>&1)" || status=$?
if [[ "$status" != 1 || "$output" != *"request failed."* ]]; then
    echo "Expected a credential-free quickstart diagnostic" >&2
    exit 1
fi
