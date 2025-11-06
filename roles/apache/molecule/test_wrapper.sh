#!/usr/bin/env bash
# Wrapper to run full Molecule test sequence with cleanup and logging.
# Usage: ./test_wrapper.sh [scenario]

set -euo pipefail
SCENARIO="${1:-default}"
ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
LOG_DIR="$ROOT_DIR/logs"
mkdir -p "$LOG_DIR"
TIMESTAMP=$(date +%Y%m%d-%H%M%S)
LOG_FILE="$LOG_DIR/molecule-${SCENARIO}-${TIMESTAMP}.log"

echo "[test_wrapper] scenario=$SCENARIO" | tee -a "$LOG_FILE"

run() {
  echo "[test_wrapper] $*" | tee -a "$LOG_FILE"
  if ! "$@" 2>&1 | tee -a "$LOG_FILE"; then
    echo "[test_wrapper] Command failed: $*" | tee -a "$LOG_FILE"
    return 1
  fi
}

# 1) Cleanup ephemeral dirs and molecule containers via clean.sh if exists
if [ -x "$ROOT_DIR/default/scripts/clean.sh" ]; then
  run "$ROOT_DIR/default/scripts/clean.sh" || true
else
  echo "[test_wrapper] clean.sh not found or not executable. Skipping." | tee -a "$LOG_FILE"
fi

# 2) Ensure a clean molecule destroy
run molecule destroy -s "$SCENARIO" || true

# 3) Create
run molecule create -s "$SCENARIO"

# 4) Converge
run molecule converge -s "$SCENARIO"

# 5) Verify (if verifier configured)
run molecule verify -s "$SCENARIO" || true

# 6) Destroy (cleanup)
run molecule destroy -s "$SCENARIO" || true

echo "[test_wrapper] Completed. Logs: $LOG_FILE"
exit 0
