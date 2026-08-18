# Theme engine bootstrap (tmux-ultimate "hyperdrive").
#
# Visuals are produced by scripts/tmux-theme.sh from palettes in themes/.
# The selected theme is applied at the very end of ~/.tmux.conf so that
# local overrides (@theme, @nerd_font) take effect first.
#
# Icons & powerline glyphs render on the *attaching* terminal, so they are on
# by default. If your terminal has no Nerd Font, add to local.tmux:
#     set -g @nerd_font off
# To pin a theme (instead of the persisted last-choice):
#     set -g @theme "catppuccin-mocha"

# Default to Nerd Font glyphs; local.tmux may override before the theme applies.
set -g @nerd_font "on"

# Keep a sane baseline while the theme applies asynchronously.
set -g status on
set -g status-interval 5
