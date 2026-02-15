#!/usr/bin/env bash
# DevOps workspace template
# Usage: bash devops.sh

session="devops"

tmux has-session -t "$session" 2>/dev/null && { tmux switch-client -t "$session"; exit 0; }

tmux new-session -d -s "$session" -n "docker"
tmux send-keys -t "$session:docker" "docker ps 2>/dev/null || echo 'Docker not running'" Enter

tmux new-window -t "$session" -n "k8s"
tmux send-keys -t "$session:k8s" "kubectl get pods --all-namespaces 2>/dev/null || echo 'kubectl not found'" Enter

tmux new-window -t "$session" -n "logs"
tmux send-keys -t "$session:logs" "echo '# Tail your logs here'" Enter

tmux new-window -t "$session" -n "monitor"
tmux send-keys -t "$session:monitor" "htop 2>/dev/null || top" Enter

tmux new-window -t "$session" -n "shell"

tmux select-window -t "$session:docker"
tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
