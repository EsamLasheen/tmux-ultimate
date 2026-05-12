# Popups and interactive pickers.

bind f display-popup -E -w 70% -h 70% "~/.tmux/scripts/tmux-session-picker.sh"
bind t display-popup -E -w 80% -h 80% -d "#{pane_current_path}" "tmux new-session -A -s scratch"
bind T display-popup -E -w 85% -h 85% "btop 2>/dev/null || htop 2>/dev/null || top"
bind g display-popup -E -w 90% -h 90% -d "#{pane_current_path}" "lazygit 2>/dev/null || git log --oneline --graph --decorate --all"
bind e display-popup -E -w 90% -h 85% -d "#{pane_current_path}" "ranger 2>/dev/null || mc 2>/dev/null || ls -laF --color=auto"
bind ? command-prompt -p "man page:" "display-popup -E -w 80% -h 80% 'man %%'"
bind C-f display-popup -E -w 90% -h 85% -d "#{pane_current_path}" "~/.tmux/scripts/tmux-file-picker.sh '#{pane_id}'"
bind C-k display-popup -E -w 80% -h 70% "~/.tmux/scripts/tmux-process-picker.sh"
