#!/usr/bin/env bash
set -euo pipefail

pid="$(ps -u "$(id -u)" -o pid=,pcpu=,pmem=,etime=,comm= |
  sort -k2,2nr |
  fzf --reverse --header='select one of your processes to terminate' |
  awk '{print $1}' || true)"

[ -n "${pid:-}" ] || exit 0
kill "$pid"
printf 'sent SIGTERM to %s\n' "$pid"
sleep 1
