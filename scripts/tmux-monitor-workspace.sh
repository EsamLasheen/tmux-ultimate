#!/usr/bin/env bash
set -euo pipefail

session="${TMUX_MONITOR_SESSION:-monitor}"
if tmux has-session -t "$session" 2>/dev/null; then
  tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
  exit 0
fi

tmux new-session -d -s "$session" -n system -c "$HOME"
tmux send-keys -t "$session:system" "btop 2>/dev/null || htop 2>/dev/null || top" Enter

tmux new-window -t "$session" -n tmux -c "$HOME"
tmux send-keys -t "$session:tmux" "watch -n 5 '~/.tmux/scripts/tmux-doctor.sh | sed -n \"1,80p\"'" Enter

tmux new-window -t "$session" -n journal -c "$HOME"
tmux send-keys -t "$session:journal" "journalctl -f 2>/dev/null || journalctl --user -f 2>/dev/null" Enter

tmux select-window -t "$session:system"
tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
