#!/usr/bin/env bash
# Inspect or force the Nerd Font glyph mode for the status line.
#
# Icons render on the *attaching* terminal, not the tmux server, so server-side
# font detection is only a hint. The default is ON; force it off if your
# terminal lacks a Nerd Font and you see boxes:
#
#   tmux-font-detect.sh            # report current state + server hint
#   tmux-font-detect.sh on|off     # force the mode, then re-apply the theme
set -euo pipefail

mode="${1:-}"
case "$mode" in
  on|off)
    tmux set-option -g @nerd_font "$mode"
    "$HOME/.tmux/scripts/tmux-theme.sh" apply >/dev/null 2>&1 || true
    echo "@nerd_font=$mode (theme re-applied)"
    exit 0
    ;;
esac

hint="off"
if command -v fc-list >/dev/null 2>&1 && fc-list 2>/dev/null | grep -qi 'nerd'; then
  hint="on"
fi
current="$(tmux show-options -gqv @nerd_font 2>/dev/null || echo unset)"
echo "server nerd-font hint : $hint  (fc-list)"
echo "current @nerd_font    : $current"
echo "note: glyphs render on the attaching terminal."
echo "force with: tmux-font-detect.sh on|off"
