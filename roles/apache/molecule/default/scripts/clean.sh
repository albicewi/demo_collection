#!/usr/bin/env bash
# Cleanup script for Molecule scenario
set -euo pipefail

echo "[molecule-clean] Removing Molecule ephemeral dirs in $HOME/.ansible/tmp/"
rm -rf "$HOME/.ansible/tmp/molecule.*" || true

echo "[molecule-clean] Removing containers whose name match 'molecule'"
ids=$(docker ps -a --filter "name=molecule" -q || true)
if [ -n "${ids}" ]; then
  docker rm -f ${ids} || true
else
  echo "[molecule-clean] no containers matching 'molecule'"
fi

echo "[molecule-clean] Done."
