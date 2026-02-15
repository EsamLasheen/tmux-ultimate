#!/usr/bin/env bash
# Sysadmin workspace template
# Usage: bash sysadmin.sh

session="sysadmin"

tmux has-session -t "$session" 2>/dev/null && { tmux switch-client -t "$session"; exit 0; }

tmux new-session -d -s "$session" -n "monitor"
tmux send-keys -t "$session:monitor" "htop 2>/dev/null || top" Enter

tmux new-window -t "$session" -n "logs"
tmux send-keys -t "$session:logs" "journalctl -f 2>/dev/null || tail -f /var/log/syslog 2>/dev/null || echo 'No logs'" Enter

tmux new-window -t "$session" -n "network"
tmux send-keys -t "$session:network" "ss -tlnp 2>/dev/null || netstat -tlnp" Enter

tmux new-window -t "$session" -n "disk"
tmux send-keys -t "$session:disk" "df -h && echo '' && lsblk 2>/dev/null" Enter

tmux new-window -t "$session" -n "shell"

tmux select-window -t "$session:monitor"
tmux switch-client -t "$session" 2>/dev/null || tmux attach -t "$session"
