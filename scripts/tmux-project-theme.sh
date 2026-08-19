#!/usr/bin/env bash
# Per-project theming: if the selected window's working directory contains a
# .tmux-theme file, apply the theme named inside it (one key per line).
#
#   echo dracula > ~/src/myproj/.tmux-theme
#
# Receives the pane path as $1 from the tmux hook, falling back to
# display-message if the argument is absent. Exits fast when no .tmux-theme
# file is present and never re-applies a theme that is already active.
set -euo pipefail

cwd="${1:-$(tmux display-message -p '#{pane_current_path}' 2>/dev/null || true)}"
[ -n "$cwd" ] || exit 0

f="$cwd/.tmux-theme"
[ -r "$f" ] || exit 0

want="$(head -n1 "$f" 2>/dev/null | tr -d '[:space:]')"
[ -n "$want" ] || exit 0

cur="$(tmux show-options -gqv @theme_key 2>/dev/null || true)"
[ "$want" = "$cur" ] && exit 0

"$HOME/.tmux/scripts/tmux-theme.sh" apply "$want" >/dev/null 2>&1 || true
