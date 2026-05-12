#!/usr/bin/env bash
set -euo pipefail

path="${1:-$HOME}"
session="${TMUX_AI_SESSION:-ai}"
mkdir -p "$HOME/.local/state/tmux-ultimate/agent-logs"

if tmux has-session -t "$session" 2>/dev/null; then
  tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
  exit 0
fi

tmux new-session -d -s "$session" -n codex -c "$path"
tmux send-keys -t "$session:codex" "printf 'Codex workspace. Start with: codex\\n'" Enter

tmux new-window -t "$session" -n agents -c "$path"
tmux send-keys -t "$session:agents" "printf 'Agent supervision pane. Logs: ~/.local/state/tmux-ultimate/agent-logs\\n'" Enter

tmux new-window -t "$session" -n monitor -c "$HOME"
tmux send-keys -t "$session:monitor" "btop 2>/dev/null || htop 2>/dev/null || top" Enter

tmux new-window -t "$session" -n logs -c "$HOME"
tmux send-keys -t "$session:logs" "journalctl --user -f 2>/dev/null || tail -F ~/.local/state/tmux-ultimate/logs/*.log 2>/dev/null" Enter

tmux new-window -t "$session" -n ollama -c "$HOME"
tmux send-keys -t "$session:ollama" "ollama ps 2>/dev/null || systemctl status ollama --no-pager 2>/dev/null || true" Enter

tmux select-window -t "$session:codex"
tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
