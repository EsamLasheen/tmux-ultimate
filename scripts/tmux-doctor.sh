#!/usr/bin/env bash
set -euo pipefail

echo "tmux doctor $(date -u +%Y-%m-%dT%H:%M:%SZ)"
echo
tmux -V || true
echo
echo "sessions"
tmux list-sessions -F '#{session_name} windows=#{session_windows} attached=#{session_attached} created=#{session_created_string}' 2>&1 || true
echo
echo "clients"
tmux list-clients -F '#{client_name} pid=#{client_pid} tty=#{client_tty} session=#{session_name} term=#{client_termname}' 2>&1 || true
echo
echo "panes"
tmux list-panes -a -F '#{session_name}:#{window_index}.#{pane_index} pid=#{pane_pid} dead=#{pane_dead} cwd=#{pane_current_path} cmd=#{pane_current_command}' 2>&1 || true
echo
echo "sockets"
find "/tmp/tmux-$(id -u)" -maxdepth 1 -printf '%M %u %g %p\n' 2>/dev/null || true
echo
echo "tmux environment warnings"
tmux show-environment -g 2>/dev/null | grep -E 'TOKEN|SECRET|PASSWORD|API_KEY|GITHUB|OPENAI|ANTHROPIC|XDG_RUNTIME_DIR|DBUS_SESSION' || true
echo
echo "plugin audit"
"$HOME/.tmux/scripts/tmux-plugin-audit.sh" || true
echo
echo "systemd user"
systemctl --user list-units 'tmux-ultimate*' --no-pager 2>&1 || true
