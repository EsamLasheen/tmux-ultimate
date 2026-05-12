#!/usr/bin/env bash
set -euo pipefail

state="${TMUX_ULTIMATE_STATE:-$HOME/.local/state/tmux-ultimate}"
resurrect="${TMUX_RESURRECT_DIR:-$HOME/.tmux/resurrect}"
snapshots="$state/snapshots"
logs="$state/logs"
lock="$state/snapshot.lock"
keep="${TMUX_SNAPSHOT_KEEP:-48}"
ts="$(date -u +%Y%m%dT%H%M%SZ)"

mkdir -p "$snapshots" "$logs" "$resurrect" "$state"
chmod 700 "$state" "$snapshots" "$logs" "$resurrect" 2>/dev/null || true

if ! mkdir "$lock" 2>/dev/null; then
  exit 0
fi
trap 'rmdir "$lock" 2>/dev/null || true' EXIT

save_script="$HOME/.tmux/plugins/tmux-resurrect/scripts/save.sh"
if [ -x "$save_script" ] && tmux list-sessions >/dev/null 2>&1; then
  "$save_script" >>"$logs/snapshot.log" 2>&1 || true
fi

latest="$snapshots/resurrect-$ts.tar.gz"
tar -C "$resurrect" -czf "$latest" . 2>>"$logs/snapshot.log"
chmod 600 "$latest" 2>/dev/null || true
ln -sfn "$(basename "$latest")" "$snapshots/latest.tar.gz"

find "$snapshots" -maxdepth 1 -type f -name 'resurrect-*.tar.gz' -printf '%T@ %p\n' |
  sort -rn |
  awk -v keep="$keep" 'NR > keep {print $2}' |
  xargs -r rm -f

printf '%s snapshot %s\n' "$ts" "$latest" >>"$logs/snapshot.log"
