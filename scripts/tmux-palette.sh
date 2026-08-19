#!/usr/bin/env bash
# tmux-ultimate command palette: fuzzy-launch every feature from one place.
#
#   bind C-p display-popup -E -w 62% -h 62% \
#     "~/.tmux/scripts/tmux-palette.sh '#{pane_id}' '#{session_name}'"
#
# Actions are "label<TAB>shell command". The selected command is executed once
# the picker closes; nested popups therefore open cleanly on top.
set -euo pipefail
LIB="$HOME/.tmux/scripts/tmux-lib.sh"; [ -r "$LIB" ] && . "$LIB"
need_fzf
FZF="$(fzf_bin)"
PANE="${1:-}"
SESSION="${2:-}"
S="$HOME/.tmux/scripts"

i() { if nerd_on; then printf '%s' "$1"; else printf '%s' "$2"; fi; }

actions="$(cat <<EOF
$(i $'\uf021' '>') reload config	tmux source-file ~/.tmux.conf; tmux display-message "config reloaded"
$(i $'\uf1fc' '*') switch theme	"$S/tmux-theme-picker.sh"
$(i $'\uf074' '~') random theme	"$S/tmux-theme.sh" random
$(i $'\uf009' '=') cycle tab style	"$S/tmux-theme.sh" style next
$(i $'\uf2d0' '+') new session (wizard)	"$S/tmux-session-wizard.sh"
$(i $'\uf0e8' '=') session picker	"$S/tmux-session-picker.sh"
$(i $'\uf24d' '#') clone session to scratch	tmux new-session -A -s scratch
$(i $'\uf0c5' '|') split pane right	tmux split-window -h -c "#{pane_current_path}" -t "$PANE"
$(i $'\uf0c5' '-') split pane down	tmux split-window -v -c "#{pane_current_path}" -t "$PANE"
$(i $'\uf2d0' 'z') toggle pane zoom	tmux resize-pane -Z -t "$PANE"
$(i $'\uf0f3' 'b') system monitor popup	tmux display-popup -E -w 85% -h 85% "btop 2>/dev/null || htop 2>/dev/null || top"
$(i $'\uf126' 'g') git popup	tmux display-popup -E -w 90% -h 90% -d "#{pane_current_path}" "lazygit 2>/dev/null || git log --oneline --graph --decorate --all"
$(i $'\uf07b' 'f') file browser popup	tmux display-popup -E -w 90% -h 85% -d "#{pane_current_path}" "ranger 2>/dev/null || mc 2>/dev/null || ls -laF --color=auto"
$(i $'\uf0ad' 'd') run doctor	"$S/tmux-doctor.sh; printf '\\npress enter...'; read _"
$(i $'\uf0c7' 's') save snapshot	"$S/tmux-snapshot.sh"
$(i $'\uf2ea' 'r') restore latest snapshot	"$S/tmux-restore-latest.sh"
$(i $'\uf544' 'a') AI workspace	"$S/tmux-ai-workspace.sh" "#{pane_current_path}"
$(i $'\uf201' 'm') monitor workspace	"$S/tmux-monitor-workspace.sh"
$(i $'\uf1eb' 'u') open a URL from pane	"$S/tmux-open-url.sh" "$PANE"
$(i $'\uf011' 'x') kill current session	tmux confirm-before -p "kill session $SESSION? (y/n)" "kill-session -t $SESSION"
EOF
)"

choice="$(printf '%s\n' "$actions" | "$FZF" --ansi --reverse \
  --prompt=" ⌘ tmux-ultimate> " --delimiter='\t' --with-nth=1 \
  --header="enter: run  esc: cancel" \
  --preview="echo {}" --preview-window=down:1:wrap)" || true

[ -z "${choice:-}" ] && exit 0
cmd="$(printf '%s' "$choice" | cut -f2-)"
[ -n "$cmd" ] || exit 0
eval "$cmd"
