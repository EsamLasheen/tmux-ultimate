# Shared helpers for tmux-ultimate interactive scripts.
# Source from other scripts:  . "$HOME/.tmux/scripts/tmux-lib.sh"

# Locate an fzf binary even when tmux's popup environment has a minimal PATH.
# Prints the path and returns 0, or returns 1 when unavailable.
fzf_bin() {
  local c
  if c="$(command -v fzf 2>/dev/null)"; then printf '%s\n' "$c"; return 0; fi
  for c in "$HOME/.local/bin/fzf" "$HOME/.tmux/bin/fzf" /usr/local/bin/fzf /usr/bin/fzf; do
    if [ -x "$c" ]; then printf '%s\n' "$c"; return 0; fi
  done
  return 1
}

# Require fzf or exit with a friendly message (used inside popups).
need_fzf() {
  if ! fzf_bin >/dev/null; then
    printf 'fzf not found.\nInstall it (https://github.com/junegunn/fzf) or run:\n'
    printf '  ~/.tmux/scripts/tmux-get-fzf.sh\n'
    printf '\npress enter to close...'; read -r _
    exit 1
  fi
}

# True when Nerd Font glyphs are enabled for the status line.
nerd_on() {
  [ "$(tmux show-options -gqv @nerd_font 2>/dev/null)" = "on" ]
}

# Read a @theme_* palette value with a fallback.
theme_color() {
  tmux show-options -gqv "@theme_$1" 2>/dev/null || printf '%s' "$2"
}
