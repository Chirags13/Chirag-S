#!/usr/bin/env bash
set -euo pipefail

if ! command -v vectorcast >/dev/null 2>&1; then
  echo "VectorCAST CLI not found. Install VectorCAST and expose 'vectorcast' in PATH." >&2
  exit 1
fi

vectorcast --unit-test native/safety/control_logic.c --output build/vectorcast-report
