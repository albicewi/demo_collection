#!/usr/bin/env bash
# Wrapper helper for Molecule: cleanup ephemeral state then recreate scenario
# Usage: ./create_wrapper.sh [scenario]
# Default scenario: default

set -euo pipefail
SCENARIO="${1:-default}"
HOME_DIR="${HOME:-/home/willy}"
EPHEMERAL_PATTERN="$HOME_DIR/.ansible/tmp/molecule.*"

echo "[create_wrapper] scenario=\"$SCENARIO\""
echo "[create_wrapper] Removing ephemeral dirs matching: $EPHEMERAL_PATTERN"
rm -rf $EPHEMERAL_PATTERN || true

echo "[create_wrapper] Running: molecule destroy -s $SCENARIO (may be a no-op)"
molecule destroy -s "$SCENARIO" || true

echo "[create_wrapper] Running: molecule create -s $SCENARIO"
molecule create -s "$SCENARIO"

echo "[create_wrapper] Done."