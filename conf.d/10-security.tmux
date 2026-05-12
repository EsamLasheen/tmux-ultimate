# Security posture for long-lived panes.

# Keep tmux from injecting sensitive login-manager and credential state into new
# panes. SSH_AUTH_SOCK is allowed because agent forwarding is an expected tmux
# workflow; token-like variables are removed by tmux-env-sanitize.sh.
set -g update-environment "DISPLAY SSH_AUTH_SOCK SSH_CONNECTION SSH_TTY TERM TERM_PROGRAM COLORTERM LANG LC_ALL LC_CTYPE"

set -g lock-after-time 0
set -g lock-command "vlock 2>/dev/null || read -rsp 'tmux locked; press enter to continue'"
set -g visual-activity off
set -g visual-bell off
set -g visual-silence off

# Pane logging is available on demand, but default paths are private.
set -g @logging-path "$HOME/.local/state/tmux-ultimate/logs"
set -g @screen-capture-path "$HOME/.local/state/tmux-ultimate/logs"
set -g @save-complete-history-path "$HOME/.local/state/tmux-ultimate/logs"
