# Persistence and recovery bindings.

set -g @resurrect-dir "$HOME/.tmux/resurrect"
set -g @resurrect-capture-pane-contents "off"
set -g @resurrect-strategy-vim "session"
set -g @resurrect-strategy-nvim "session"
set -g @resurrect-processes "vim nvim man less tail top htop btop ssh mosh-client lazygit"

set -g @continuum-restore "on"
set -g @continuum-save-interval "15"

bind R run-shell -b "~/.tmux/scripts/tmux-snapshot.sh" \; display-message "tmux snapshot requested"
# C-r is owned by tmux-resurrect; snapshot restore lives on M-r.
bind M-r run-shell -b "~/.tmux/scripts/tmux-restore-latest.sh" \; display-message "tmux restore requested"
bind W display-popup -E -w 90% -h 85% "~/.tmux/scripts/tmux-doctor.sh; printf '\npress enter...'; read _"
