#!/usr/bin/env bash
# Retry transient signing-service failures without bypassing transparency logging.
set -Eeuo pipefail

error_file="$(mktemp)"
trap 'rm -f "$error_file"' EXIT
for attempt in 1 2 3; do
  if cosign sign "$@" 2>"$error_file"; then
    cat "$error_file" >&2
    exit 0
  else
    status=$?
  fi
  cat "$error_file" >&2
  if ! grep -Eq 'context deadline exceeded|TLS handshake timeout|i/o timeout|connection reset by peer' "$error_file" || [[ "$attempt" == 3 ]]; then
    exit "$status"
  fi
  echo "Signing service temporarily unavailable; retrying ($attempt/3)" >&2
  sleep 10
done
