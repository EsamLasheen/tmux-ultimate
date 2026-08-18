#!/usr/bin/env bash
# Extract URLs from a pane's scrollback, fuzzy-pick one, then open/copy it.
#   tmux-open-url.sh [pane_id]
set -euo pipefail
LIB="$HOME/.tmux/scripts/tmux-lib.sh"; [ -r "$LIB" ] && . "$LIB"
need_fzf
FZF="$(fzf_bin)"
PANE="${1:-}"

content="$(tmux capture-pane -pJ -S -3000 ${PANE:+-t "$PANE"} 2>/dev/null || true)"
url="$(printf '%s\n' "$content" \
  | grep -oE 'https?://[A-Za-z0-9._~:/?#@!$&*+,;=%-]+' \
  | awk '!seen[$0]++' \
  | "$FZF" --ansi --reverse --prompt=" url> " --header="enter: open/copy")" || true
[ -n "${url:-}" ] || exit 0

if command -v xdg-open >/dev/null 2>&1; then
  xdg-open "$url" >/dev/null 2>&1 || true
fi
tmux set-buffer -- "$url" 2>/dev/null || true
tmux display-message "copied to buffer: $url" 2>/dev/null || true
