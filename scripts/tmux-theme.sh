#!/usr/bin/env bash
# tmux-ultimate theme engine.
#
# Applies a color palette (themes/*.theme) to every tmux surface: status line,
# window tabs (powerline style), pane borders, copy mode, messages and popups.
#
# Usage:
#   tmux-theme.sh list                 list available themes (key<TAB>name)
#   tmux-theme.sh current              print the active theme key
#   tmux-theme.sh apply <key>          apply a theme and persist the choice
#   tmux-theme.sh random               apply a random theme
#
# The selected palette is also exported as @theme_* user options so status
# widgets (tmux-widgets.sh) can match the active theme.
set -euo pipefail

THEMES_DIR="${TMUX_ULTIMATE_THEMES:-$HOME/.tmux/themes}"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/tmux-ultimate"
THEME_STATE="$STATE_DIR/theme"
STYLE_STATE="$STATE_DIR/style"

# powerline separator glyphs
SEP_R=$'\ue0b0'   # solid right triangle
SEP_L=$'\ue0b2'   # solid left triangle

die() { printf 'tmux-theme: %s\n' "$*" >&2; exit 1; }

have_theme() { [ -f "$THEMES_DIR/$1.theme" ]; }

current_theme() {
  local opt
  opt="$(tmux show-options -gqv @theme 2>/dev/null || true)"
  if [ -n "$opt" ] && have_theme "$opt"; then
    printf '%s\n' "$opt"; return
  fi
  if [ -r "$THEME_STATE" ]; then
    head -n1 "$THEME_STATE"
  else
    printf 'catppuccin-mocha\n'
  fi
}

list_themes() {
  local f base
  for f in "$THEMES_DIR"/*.theme; do
    [ -e "$f" ] || continue
    base="$(basename "$f" .theme)"
    NAME=""
    # shellcheck disable=SC1090
    . "$f"
    printf '%s\t%s\n' "$base" "${NAME:-$base}"
  done
}

# Window tab style: pill (powerline), solid (flush blocks), minimal (text).
get_style() {
  local s
  s="$(tmux show-options -gqv @theme_style 2>/dev/null || true)"
  case "$s" in pill|solid|minimal) printf '%s\n' "$s"; return ;; esac
  if [ -r "$STYLE_STATE" ]; then
    head -n1 "$STYLE_STATE"
  else
    printf 'pill\n'
  fi
}

# Load a palette file into globals, with safe defaults.
load_palette() {
  NAME=""; LIGHT=0
  BG0=""; BG1=""; BG2=""; FG0=""; FG1=""; FG2=""
  ACCENT=""; GREEN=""; YELLOW=""; RED=""; PURPLE=""; CYAN=""; ORANGE=""; SELECT=""
  # shellcheck disable=SC1090
  . "$THEMES_DIR/$1.theme"
  : "${NAME:=$1}" "${LIGHT:=0}"
  : "${BG0:=#1a1b26}" "${BG1:=#24283b}" "${BG2:=#16161e}"
  : "${FG0:=#c0caf5}" "${FG1:=#a9b1d6}" "${FG2:=#565f89}"
  : "${ACCENT:=#7aa2f7}" "${GREEN:=#9ece6a}" "${YELLOW:=#e0af68}"
  : "${RED:=#f7768e}" "${PURPLE:=#bb9af7}" "${CYAN:=#7dcfff}"
  : "${ORANGE:=#ff9e64}" "${SELECT:=#2d3f5e}"
}

# Export the palette as tmux user options for widgets and introspection.
export_palette_options() {
  tmux set-option -g @theme_key "$1"
  tmux set-option -g @theme_name "$NAME"
  tmux set-option -g @theme_light "$LIGHT"
  tmux set-option -g @theme_bg0 "$BG0";   tmux set-option -g @theme_bg1 "$BG1"
  tmux set-option -g @theme_bg2 "$BG2";   tmux set-option -g @theme_fg0 "$FG0"
  tmux set-option -g @theme_fg1 "$FG1";   tmux set-option -g @theme_fg2 "$FG2"
  tmux set-option -g @theme_accent "$ACCENT"; tmux set-option -g @theme_green "$GREEN"
  tmux set-option -g @theme_yellow "$YELLOW"; tmux set-option -g @theme_red "$RED"
  tmux set-option -g @theme_purple "$PURPLE"; tmux set-option -g @theme_cyan "$CYAN"
  tmux set-option -g @theme_orange "$ORANGE"; tmux set-option -g @theme_select "$SELECT"
}

render_theme() {
  local nf icon_session icon_host icon_prefix icon_zoom icon_sync
  nf="$(tmux show-options -gqv @nerd_font 2>/dev/null || printf 'off')"

  if [ "$nf" = "on" ]; then
    icon_session=$'\uf2d0'; icon_host=$'\uf233'
    icon_prefix=$'\uf084';  icon_zoom=$'\uf065'; icon_sync=$'\uf021'
  else
    icon_session="◆"; icon_host="⌂"
    icon_prefix="P";  icon_zoom="Z"; icon_sync="S"
  fi

  # ---- base status bar ----------------------------------------------------
  tmux set-option -g status-style "bg=$BG0,fg=$FG1"
  tmux set-option -g status-justify left
  tmux set-option -g status-position bottom
  tmux set-option -g status-left-length 80
  tmux set-option -g status-right-length 240

  # ---- status-left: session pill + host -----------------------------------
  local left
  if [ "$nf" = "on" ]; then
    left="#[fg=$ACCENT,bg=$BG0]$SEP_R#[fg=$BG0,bg=$ACCENT,bold] $icon_session #S "
    left+="#[fg=$ACCENT,bg=$BG0]$SEP_L#[fg=$FG1,bg=$BG0] $icon_host #H "
  else
    left="#[bg=$ACCENT,fg=$BG0,bold] $icon_session #S "
    left+="#[bg=$BG0,fg=$FG1] $icon_host #H "
  fi
  tmux set-option -g status-left "$left"

  # ---- status-right: mode indicators + theme-aware widgets ----------------
  # Style directives inside #{?...} must be comma-free or tmux misparses them.
  local m_prefix m_zoom m_sync right
  m_prefix="#[bg=$PURPLE]#[fg=$BG0]#[bold] $icon_prefix PREFIX #[bg=$BG0]#[fg=$FG1]"
  m_zoom="#[fg=$YELLOW]#[bold] $icon_zoom ZOOM #[fg=$FG1]"
  m_sync="#[bg=$RED]#[fg=$BG0]#[bold] $icon_sync SYNC #[bg=$BG0]#[fg=$FG1]"
  right="#{?client_prefix,$m_prefix,}"
  right+="#{?window_zoomed_flag,$m_zoom,}"
  right+="#{?pane_synchronized,$m_sync,}"
  right+="#(~/.tmux/scripts/tmux-widgets.sh '#{pane_current_path}')"
  tmux set-option -g status-right "$right"

  # ---- window tabs (pill | solid | minimal) ------------------------------
  local style cur inact sep
  style="$(get_style)"
  sep=" "
  case "$style" in
    minimal)
      cur="#[fg=$ACCENT,bold] #I #W "
      inact="#[fg=$FG2] #I #W "
      ;;
    solid)
      cur="#[bg=$ACCENT,fg=$BG0,bold] #I #W "
      inact="#[bg=$BG1,fg=$FG1] #I #W "
      sep=""
      ;;
    *)  # pill (powerline when glyphs available, blocks otherwise)
      if [ "$nf" = "on" ]; then
        cur="#[fg=$ACCENT,bg=$BG0]$SEP_R#[fg=$BG0,bg=$ACCENT,bold] #I #W #[fg=$ACCENT,bg=$BG0]$SEP_L"
        inact="#[fg=$BG1,bg=$BG0]$SEP_R#[fg=$FG1,bg=$BG1] #I #W #[fg=$BG1,bg=$BG0]$SEP_L"
      else
        cur="#[bg=$ACCENT,fg=$BG0,bold] #I #W "
        inact="#[bg=$BG1,fg=$FG1] #I #W "
      fi
      ;;
  esac
  tmux set-window-option -g window-status-separator "$sep"
  tmux set-window-option -g window-status-current-format "$cur"
  tmux set-window-option -g window-status-format "$inact"
  tmux set-window-option -g window-status-activity-style "fg=$YELLOW,bold"
  tmux set-window-option -g window-status-bell-style "fg=$RED,bold"
  tmux set-window-option -g window-status-last-style "fg=$CYAN"

  # ---- pane borders -------------------------------------------------------
  tmux set-window-option -g pane-border-status top
  tmux set-window-option -g pane-border-format \
    " #[fg=$ACCENT]#I #[fg=$FG0]#{pane_current_command} #[fg=$FG2]#{b:pane_current_path}#{?pane_active,,#[fg=$FG2] ●}"
  tmux set-window-option -g pane-border-style "fg=$BG1"
  tmux set-window-option -g pane-active-border-style "fg=$ACCENT"

  # ---- interaction surfaces ----------------------------------------------
  tmux set-window-option -g mode-style "bg=$ACCENT,fg=$BG0,bold"
  tmux set-option -g message-style "bg=$ACCENT,fg=$BG0,bold"
  tmux set-option -g message-command-style "bg=$PURPLE,fg=$BG0,bold"
  tmux set-window-option -g copy-mode-match-style "bg=$SELECT,fg=$YELLOW"
  tmux set-window-option -g copy-mode-current-match-style "bg=$YELLOW,fg=$BG0,bold"
  tmux set-window-option -g copy-mode-mark-style "bg=$ACCENT,fg=$BG0"
  tmux set-option -g display-panes-colour "$PURPLE"
  tmux set-option -g display-panes-active-colour "$ACCENT"

  # ---- popups -------------------------------------------------------------
  tmux set-option -g popup-border-style "fg=$ACCENT"
  tmux set-option -g popup-style "bg=$BG1,fg=$FG0"
  if tmux -V | awk '{split($2,a,"."); exit !(a[1]>3 || (a[1]==3 && a[2]>=5))}'; then
    tmux set-option -g popup-active-border-style "fg=$GREEN"
  fi
}

apply_theme() {
  local key="$1"
  have_theme "$key" || die "unknown theme '$key' (try: tmux-theme.sh list)"
  load_palette "$key"
  export_palette_options "$key"
  render_theme
  mkdir -p "$STATE_DIR" 2>/dev/null || true
  printf '%s\n' "$key" > "$THEME_STATE" 2>/dev/null || true
  tmux display-message "theme: $NAME" 2>/dev/null || true
}

random_theme() {
  local keys key
  keys="$(list_themes | cut -f1)"
  key="$(printf '%s\n' "$keys" | sort -R | head -n1)"
  apply_theme "$key"
}

# Set or cycle the window tab style, then re-render with the active palette.
set_style() {
  local s
  s="${1:-next}"
  if [ "$s" = "next" ]; then
    case "$(get_style)" in
      pill) s="solid" ;;
      solid) s="minimal" ;;
      *) s="pill" ;;
    esac
  fi
  case "$s" in pill|solid|minimal) ;; *) die "unknown style '$s' (pill|solid|minimal)" ;; esac
  tmux set-option -g @theme_style "$s"
  mkdir -p "$STATE_DIR" 2>/dev/null || true
  printf '%s\n' "$s" > "$STYLE_STATE" 2>/dev/null || true
  load_palette "$(current_theme)"
  render_theme
  tmux display-message "tab style: $s" 2>/dev/null || true
}

# Print a palette preview (colored swatches) for use in fzf --preview.
preview_theme() {
  have_theme "$1" || { printf 'unknown theme: %s\n' "$1"; return 1; }
  load_palette "$1"
  local c val r g b
  printf '\n  \033[1m%s\033[0m  (%s)\n\n' "$NAME" "$1"
  for c in BG0 BG1 BG2 FG0 FG1 ACCENT GREEN YELLOW RED PURPLE CYAN ORANGE SELECT; do
    val="${!c}"
    r=$((16#${val:1:2})); g=$((16#${val:3:2})); b=$((16#${val:5:2}))
    printf '  \033[48;2;%d;%d;%dm      \033[0m  %-7s %s\n' "$r" "$g" "$b" "$c" "$val"
  done
  printf '\n'
}

cmd="${1:-apply}"
case "$cmd" in
  list)    list_themes ;;
  current) current_theme ;;
  apply)   apply_theme "${2:-$(current_theme)}" ;;
  random)  random_theme ;;
  style)   set_style "${2:-next}" ;;
  preview) preview_theme "${2:?theme key required}" ;;
  *)       die "unknown command '$cmd' (list|current|apply|random|style|preview)" ;;
esac
