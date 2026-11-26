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
