# TPM plugin bootstrap. Keep this list conservative for VPS reliability.

set -g @plugin "tmux-plugins/tpm"
set -g @plugin "tmux-plugins/tmux-resurrect"
set -g @plugin "tmux-plugins/tmux-continuum"
set -g @plugin "sainnhe/tmux-fzf"
set -g @plugin "tmux-plugins/tmux-yank"
set -g @plugin "tmux-plugins/tmux-open"
set -g @plugin "tmux-plugins/tmux-copycat"
set -g @plugin "tmux-plugins/tmux-sessionist"
set -g @plugin "christoomey/vim-tmux-navigator"

set -g @yank_selection_mouse "clipboard"
set -g @yank_action "copy-pipe-and-cancel"
set -g @open-S "https://www.google.com/search?q="

set-environment -g TMUX_FZF_LAUNCH_KEY "F3"
set-environment -g TMUX_FZF_PREVIEW "1"
set-environment -g TMUX_FZF_ORDER "session|window|pane|command|keybinding|clipboard|process"

if-shell -b '[ -x "$HOME/.tmux/plugins/tpm/tpm" ]' 'run "$HOME/.tmux/plugins/tpm/tpm"' 'display-message "TPM missing; run ~/.tmux/scripts/tmux-plugin-bootstrap.sh"'
