#!/usr/bin/env bash
# Docker / containers workspace
# Usage: bash docker.sh

session="docker"

tmux has-session -t "$session" 2>/dev/null && { tmux switch-client -t "$session"; exit 0; }

tmux new-session -d -s "$session" -n "ps"
tmux send-keys -t "$session:ps" "docker ps -a 2>/dev/null || echo 'docker not available'" Enter

tmux new-window -t "$session" -n "images"
tmux send-keys -t "$session:images" "docker images 2>/dev/null || echo 'docker not available'" Enter

tmux new-window -t "$session" -n "logs"
tmux send-keys -t "$session:logs" "echo '# docker logs -f <container>'" Enter

tmux new-window -t "$session" -n "compose"
tmux send-keys -t "$session:compose" "echo '# docker compose up / down'" Enter

tmux new-window -t "$session" -n "shell"

tmux select-window -t "$session:ps"
tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
