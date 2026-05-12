#!/usr/bin/env bash
set -euo pipefail

session="${1:-god}"
"$HOME/.tmux/scripts/tmux-clean-sockets.sh" || true

if ! tmux list-sessions >/dev/null 2>&1; then
  tmux new-session -d -s "$session" -n shell -c "$HOME"
fi

if ! tmux has-session -t "$session" 2>/dev/null; then
  tmux new-session -d -s "$session" -n shell -c "$HOME"
fi

"$HOME/.tmux/scripts/tmux-env-sanitize.sh" || true
"$HOME/.tmux/scripts/tmux-snapshot.sh" || true
