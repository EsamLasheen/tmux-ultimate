#!/usr/bin/env bash
set -euo pipefail

session="${1:-god}"
home="${HOME:?HOME is required}"

mkdir -p "$home/.tmux/resurrect" "$home/.local/state/tmux-ultimate/logs" "$home/.local/state/tmux-ultimate/snapshots"
chmod 700 "$home/.tmux" "$home/.tmux/resurrect" "$home/.local/state/tmux-ultimate" "$home/.local/state/tmux-ultimate/logs" "$home/.local/state/tmux-ultimate/snapshots" 2>/dev/null || true

"$home/.tmux/scripts/tmux-clean-sockets.sh" || true

if ! tmux has-session -t "$session" 2>/dev/null; then
  tmux new-session -d -s "$session" -n shell -c "$home"
  tmux set-option -t "$session" remain-on-exit off >/dev/null 2>&1 || true
fi

"$home/.tmux/scripts/tmux-env-sanitize.sh" || true

if [ "$(tmux list-sessions 2>/dev/null | wc -l)" -le 1 ] && [ -x "$home/.tmux/plugins/tmux-resurrect/scripts/restore.sh" ]; then
  "$home/.tmux/scripts/tmux-restore-latest.sh" >/dev/null 2>&1 || true
fi

"$home/.tmux/scripts/tmux-snapshot.sh" >/dev/null 2>&1 || true
