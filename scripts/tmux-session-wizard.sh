#!/usr/bin/env bash
# Session wizard: spin up a new session from a template, or a blank one.
# Templates live in ~/.tmux/sessions/*.sh.
set -euo pipefail
LIB="$HOME/.tmux/scripts/tmux-lib.sh"; [ -r "$LIB" ] && . "$LIB"
need_fzf
FZF="$(fzf_bin)"
SESS_DIR="$HOME/.tmux/sessions"

# "key<TAB>description" rows: one per template, plus a blank option.
rows=""
for t in "$SESS_DIR"/*.sh; do
  [ -e "$t" ] || continue
  name="$(basename "$t" .sh)"
  desc="$(sed -n '2s/^#[[:space:]]*//p' "$t" 2>/dev/null)"
  rows+="${name}\t${desc:-workspace template}\n"
done
rows+="blank\tcreate an empty session\n"

sel="$(printf '%b' "$rows" | "$FZF" --ansi --reverse \
        --prompt=" new session> " --delimiter='\t' \
        --header="enter: create  esc: cancel" | cut -f1)" || true
[ -n "${sel:-}" ] || exit 0

if [ "$sel" = "blank" ]; then
  name="$(printf '\n' | "$FZF" --print-query --prompt=" session name> " | tail -n1)" || true
  name="${name//[^A-Za-z0-9_-]/}"
  [ -n "$name" ] || exit 0
  if tmux has-session -t "$name" 2>/dev/null; then
    tmux switch-client -t "$name" 2>/dev/null || true
  else
    tmux new-session -d -s "$name" -c "$HOME"
    tmux switch-client -t "$name" 2>/dev/null || true
  fi
  exit 0
fi

# Run the chosen template; templates create + switch into their own session.
if [ -x "$SESS_DIR/$sel.sh" ]; then
  "$SESS_DIR/$sel.sh"
else
  bash "$SESS_DIR/$sel.sh"
fi
