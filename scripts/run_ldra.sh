#!/usr/bin/env bash
set -euo pipefail

if ! command -v ldra >/dev/null 2>&1; then
  echo "LDRA CLI not found. Install LDRA and expose 'ldra' in PATH." >&2
  exit 1
fi

ldra --project native/safety/control_logic.c --report build/ldra-report
