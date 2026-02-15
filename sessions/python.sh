#!/usr/bin/env bash
# Python Development workspace template
# Usage: bash python.sh [project_path]

path="${1:-$(pwd)}"
session="python"

tmux has-session -t "$session" 2>/dev/null && { tmux switch-client -t "$session"; exit 0; }

tmux new-session -d -s "$session" -n "editor" -c "$path"
tmux send-keys -t "$session:editor" "vim . 2>/dev/null || nano" Enter

tmux new-window -t "$session" -n "repl" -c "$path"
tmux send-keys -t "$session:repl" "python3" Enter

tmux new-window -t "$session" -n "test" -c "$path"
tmux send-keys -t "$session:test" "echo '# pytest / python -m unittest'" Enter

tmux new-window -t "$session" -n "debug" -c "$path"
tmux send-keys -t "$session:debug" "echo '# Debug here'" Enter

tmux new-window -t "$session" -n "shell" -c "$path"

tmux select-window -t "$session:editor"
tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
