#!/usr/bin/env bash
# Dev environment templates
# Called with: bash session_menu.sh <template_name> [path]

template="$1"
path="${2:-$(pwd)}"

case "$template" in
  webdev)
    tmux rename-window "editor"
    tmux send-keys "cd $path && vim ." Enter
    tmux new-window -n "server" -c "$path"
    tmux send-keys "# Start your dev server here" Enter
    tmux new-window -n "git" -c "$path"
    tmux send-keys "git status" Enter
    tmux new-window -n "shell" -c "$path"
    tmux select-window -t 1
    ;;
  sysadmin)
    tmux rename-window "monitor"
    tmux send-keys "htop" Enter
    tmux new-window -n "logs"
    tmux send-keys "journalctl -f 2>/dev/null || tail -f /var/log/syslog 2>/dev/null || echo 'No logs found'" Enter
    tmux new-window -n "network"
    tmux send-keys "ss -tlnp 2>/dev/null || netstat -tlnp" Enter
    tmux new-window -n "shell"
    tmux select-window -t 1
    ;;
  python)
    tmux rename-window "editor"
    tmux send-keys "cd $path && vim ." Enter
    tmux new-window -n "repl" -c "$path"
    tmux send-keys "python3" Enter
    tmux new-window -n "test" -c "$path"
    tmux send-keys "# Run tests: pytest" Enter
    tmux new-window -n "shell" -c "$path"
    tmux select-window -t 1
    ;;
  devops)
    tmux rename-window "docker"
    tmux send-keys "docker ps" Enter
    tmux new-window -n "k8s"
    tmux send-keys "kubectl get pods 2>/dev/null || echo 'kubectl not found'" Enter
    tmux new-window -n "logs"
    tmux send-keys "docker logs -f \$(docker ps -q | head -1) 2>/dev/null || echo 'No containers'" Enter
    tmux new-window -n "shell"
    tmux select-window -t 1
    ;;
  *)
    echo "Unknown template: $template"
    echo "Available: webdev, sysadmin, python, devops"
    ;;
esac
