#!/usr/bin/env bash
# Fuzzy theme picker with live palette preview.
set -euo pipefail
LIB="$HOME/.tmux/scripts/tmux-lib.sh"; [ -r "$LIB" ] && . "$LIB"
need_fzf
FZF="$(fzf_bin)"
ENGINE="$HOME/.tmux/scripts/tmux-theme.sh"

sel="$("$ENGINE" list \
  | awk -F'\t' '{printf "%-18s  %s\n", $1, $2}' \
  | "$FZF" --ansi --reverse --prompt=" theme> " \
           --header="enter: apply  esc: cancel" \
           --preview="$ENGINE preview {1}" \
           --preview-window=right:40% \
  | awk '{print $1}')" || true

[ -n "${sel:-}" ] && "$ENGINE" apply "$sel"
exit 0
