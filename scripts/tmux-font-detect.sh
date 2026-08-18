#!/usr/bin/env bash
# Detect Nerd Font availability so the status line can use icon glyphs.
#
# Heuristic: any font family matching "Nerd Font" on the server's fontconfig.
# Override the result at any time with:
#   tmux set -g @nerd_font on     # or off
#
# Idempotent and exit-safe: never fails, never errors if fc-list is absent.
set -euo pipefail

current="$(tmux show-options -gqv @nerd_font 2>/dev/null || true)"
case "$current" in
  on|off) exit 0 ;;
esac

if command -v fc-list >/dev/null 2>&1 && fc-list 2>/dev/null | grep -qi 'nerd'; then
  tmux set-option -g @nerd_font on
else
  tmux set-option -g @nerd_font off
fi
