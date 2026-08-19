# Popups and interactive pickers.

bind f display-popup -E -w 70% -h 70% "~/.tmux/scripts/tmux-session-picker.sh"
bind t display-popup -E -w 80% -h 80% -d "#{pane_current_path}" "tmux new-session -A -s scratch"
bind T display-popup -E -w 85% -h 85% "btop 2>/dev/null || htop 2>/dev/null || top"
bind g display-popup -E -w 90% -h 90% -d "#{pane_current_path}" "lazygit 2>/dev/null || git log --oneline --graph --decorate --all"
bind e display-popup -E -w 90% -h 85% -d "#{pane_current_path}" "ranger 2>/dev/null || mc 2>/dev/null || ls -laF --color=auto"
bind ? command-prompt -p "man page:" "display-popup -E -w 80% -h 80% 'man %%'"
bind C-f display-popup -E -w 90% -h 85% -d "#{pane_current_path}" "~/.tmux/scripts/tmux-file-picker.sh '#{pane_id}'"
bind C-k display-popup -E -w 80% -h 70% "~/.tmux/scripts/tmux-process-picker.sh"

# ---- hyperdrive pickers ----------------------------------------------------
# y: fuzzy theme switcher with live palette preview.
bind y display-popup -E -w 70% -h 70% "~/.tmux/scripts/tmux-theme-picker.sh"
# Y: cycle window tab style (pill -> solid -> minimal).
bind Y run-shell "~/.tmux/scripts/tmux-theme.sh style next"
# C-p: the command palette (launch everything from one place).
bind C-p display-popup -E -w 62% -h 68% "~/.tmux/scripts/tmux-palette.sh '#{pane_id}' '#{session_name}'"
# N: new-session wizard (templates or blank).
bind N display-popup -E -w 60% -h 60% "~/.tmux/scripts/tmux-session-wizard.sh"
# u: grab a URL from the pane scrollback.
bind u display-popup -E -w 70% -h 60% "~/.tmux/scripts/tmux-open-url.sh '#{pane_id}'"
# i: system dashboard popup.
bind i display-popup -E -w 80% -h 80% "~/.tmux/scripts/tmux-info.sh; printf '\npress enter...'; read _"
