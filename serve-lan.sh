#!/usr/bin/env bash
set -euo pipefail

port="${1:-8000}"

if ! [[ "$port" =~ ^[0-9]+$ ]] || ((port < 1 || port > 65535)); then
  printf 'Usage: %s [port]\n' "$0" >&2
  exit 2
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo 'Python 3 is required to run the local preview server.' >&2
  exit 1
fi

printf 'Serving RELENTLESS MAYHEM!!! on port %s\n' "$port"
printf 'On this computer: http://localhost:%s/\n' "$port"

if command -v ip >/dev/null 2>&1; then
  while IFS= read -r address; do
    printf 'On your phone:    http://%s:%s/\n' "$address" "$port"
  done < <(ip -4 -o addr show scope global | awk '{split($4, a, "/"); print a[1]}')
fi

printf '\nKeep this terminal open while testing. Press Ctrl+C to stop the server.\n\n'
exec python3 -m http.server "$port" --bind 0.0.0.0
