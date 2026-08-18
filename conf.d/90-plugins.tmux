# TPM plugin bootstrap. Keep this list conservative for VPS reliability.

# Define this explicitly so TPM's command-line installer can run immediately
# after the config is sourced, without racing TPM's background initialization.
set-environment -g TMUX_PLUGIN_MANAGER_PATH "$HOME/.tmux/plugins/"

set -g @plugin "tmux-plugins/tpm"
set -g @plugin "tmux-plugins/tmux-resurrect"
set -g @plugin "tmux-plugins/tmux-continuum"
set -g @plugin "sainnhe/tmux-fzf"
set -g @plugin "tmux-plugins/tmux-yank"
set -g @plugin "tmux-plugins/tmux-sessionist"
set -g @plugin "tmux-plugins/tmux-logging"
set -g @plugin "christoomey/vim-tmux-navigator"
set -g @plugin "laktak/extrakto"
set -g @plugin "olimorris/tmux-pomodoro-plus"

set -g @yank_selection_mouse "clipboard"
set -g @yank_action "copy-pipe-and-cancel"

# tmux-logging defaults to prefix+P which conflicts with paste-buffer;
# move pane logging to prefix+L and keep full-history capture on prefix+M-p.
set -g @logging-toggle "L"
set -g @logging-full-history-toggle "M-p"

# extrakto: fuzzy autocomplete from pane history on prefix+Tab.
set -g @extrakto_key "Tab"
set -g @extrakto_split_direction "v"

# pomodoro-plus: focus timer. prefix+o start/pause, prefix+O cancel.
set -g @pomodoro_start "o"
set -g @pomodoro_cancel "O"
set -g @pomodoro_mins "25"
set -g @pomodoro_break_mins "5"

set-environment -g TMUX_FZF_LAUNCH_KEY "F3"
set-environment -g TMUX_FZF_PREVIEW "1"
set-environment -g TMUX_FZF_ORDER "session|window|pane|command|keybinding|clipboard|process"

if-shell -b '[ -x "$HOME/.tmux/plugins/tpm/tpm" ]' 'run "$HOME/.tmux/plugins/tpm/tpm"' 'display-message "TPM missing; run ~/.tmux/scripts/tmux-plugin-bootstrap.sh"'
