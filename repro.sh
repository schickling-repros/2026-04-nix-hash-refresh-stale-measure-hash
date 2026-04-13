#!/usr/bin/env bash
set -euo pipefail

# These are the concrete hashes observed in the dotfiles investigation.
recorded_hash="sha256-LUB8gKUS0CxPcGCUcTT+u92iaw37CZQGENK5lRSwGFI="
authoritative_hash="sha256-aH0qFOV4+bHo5seB5ecIY/ZfVMCfJJWU74bJ6LKrjSg="

measure_deps_build_hash_locally() {
  local build_status="$1"
  local mismatch_hash="${2:-}"

  if [ "$build_status" -eq 0 ]; then
    # Current bug: success-path returns the recorded hash from the source file.
    printf '%s\n' "$recorded_hash"
    return 0
  fi

  if [ -n "$mismatch_hash" ]; then
    # Simulates the authoritative hash surfaced by Nix on a real mismatch.
    printf '%s\n' "$mismatch_hash"
    return 0
  fi

  return 1
}

success_result="$(measure_deps_build_hash_locally 0)"
mismatch_result="$(measure_deps_build_hash_locally 1 "$authoritative_hash")"

printf 'success-path:  %s\n' "$success_result"
printf 'mismatch-path: %s\n' "$mismatch_result"

if [ "$success_result" = "$recorded_hash" ] && [ "$mismatch_result" = "$authoritative_hash" ]; then
  printf 'BUG REPRODUCED: success path returns the recorded hash instead of the authoritative hash.\n'
  exit 0
fi

printf 'UNEXPECTED: the reproduction did not match the known bug.\n' >&2
exit 1
