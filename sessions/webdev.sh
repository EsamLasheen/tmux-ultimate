#!/usr/bin/env bash
# Web Development workspace template
# Usage: bash webdev.sh [project_path]

path="${1:-$(pwd)}"
session="webdev"

tmux has-session -t "$session" 2>/dev/null && { tmux switch-client -t "$session"; exit 0; }

tmux new-session -d -s "$session" -n "editor" -c "$path"
tmux send-keys -t "$session:editor" "vim . 2>/dev/null || nano" Enter

tmux new-window -t "$session" -n "server" -c "$path"
tmux send-keys -t "$session:server" "echo '# Start your dev server here (npm run dev / yarn dev)'" Enter

tmux new-window -t "$session" -n "git" -c "$path"
tmux send-keys -t "$session:git" "git status 2>/dev/null || echo 'Not a git repo'" Enter

tmux new-window -t "$session" -n "test" -c "$path"
tmux send-keys -t "$session:test" "echo '# Run tests here'" Enter

tmux new-window -t "$session" -n "shell" -c "$path"

tmux select-window -t "$session:editor"
tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
