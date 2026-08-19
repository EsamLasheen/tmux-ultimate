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

# Window tab style: pill (powerline), solid (flush), minimal (text).
set -g @theme_style "pill"

# Keep a sane baseline while the theme applies asynchronously.
set -g status on
set -g status-interval 5

# Per-project theming: a .tmux-theme file in a window's cwd switches the theme.
set-hook -g after-select-window 'run-shell -b "~/.tmux/scripts/tmux-project-theme.sh \"#{pane_current_path}\""'
