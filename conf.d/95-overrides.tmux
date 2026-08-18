# Keybinding overrides sourced AFTER TPM initializes plugins, so tmux-ultimate
# bindings win over plugin defaults (pomodoro grabs C-p, copycat grabs C-f).

# C-p: the command palette.
bind C-p display-popup -E -w 62% -h 68% "~/.tmux/scripts/tmux-palette.sh '#{pane_id}' '#{session_name}'"

# C-f: fuzzy file picker (copycat also wants C-f).
bind C-f display-popup -E -w 90% -h 85% -d "#{pane_current_path}" "~/.tmux/scripts/tmux-file-picker.sh '#{pane_id}'"
