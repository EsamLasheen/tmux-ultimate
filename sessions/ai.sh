#!/usr/bin/env bash
# AI / agent coding workspace
# Usage: bash ai.sh [project_path]

path="${1:-$(pwd)}"
session="ai"

tmux has-session -t "$session" 2>/dev/null && { tmux switch-client -t "$session"; exit 0; }

tmux new-session -d -s "$session" -n "agent" -c "$path"
tmux send-keys -t "$session:agent" "echo '# Run your AI coding agent here (opencode / claude / aider)'" Enter

tmux new-window -t "$session" -n "editor" -c "$path"
tmux send-keys -t "$session:editor" "nvim . 2>/dev/null || vim . 2>/dev/null || echo 'no vim'" Enter

tmux new-window -t "$session" -n "run" -c "$path"
tmux send-keys -t "$session:run" "echo '# Run / test the project here'" Enter

tmux new-window -t "$session" -n "git" -c "$path"
tmux send-keys -t "$session:git" "git status 2>/dev/null || echo 'not a git repo'" Enter

tmux select-window -t "$session:agent"
tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
