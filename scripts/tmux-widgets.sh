#!/usr/bin/env bash
# Theme-aware status widgets for tmux-ultimate.
#
# Invoked from status-right as:  #(~/.tmux/scripts/tmux-widgets.sh <pane-cwd>)
# Reads the active palette from @theme_* options (set by tmux-theme.sh) so the
# widgets always match the current theme. Emits, left to right:
#   cpu  mem  disk  load  [git branch]  [battery]  user@host  clock
#
# Designed to be fork-light: one `tmux show-options` call, pure-bash parsing.
set -euo pipefail

pane_path="${1:-$PWD}"

# ---- pull palette + font mode in a single tmux call -----------------------
declare -A T
nerd="off"
while read -r k v; do
  case "$k" in
    @nerd_font) nerd="$v" ;;
    @theme_*)   T["${k#@theme_}"]="$v" ;;
  esac
done < <(tmux show-options -g 2>/dev/null || true)

c() { printf '%s' "${T[$1]:-$2}"; }
ACCENT="$(c accent '#7aa2f7')"; GREEN="$(c green '#9ece6a')"
YELLOW="$(c yellow '#e0af68')"; RED="$(c red '#f7768e')"
PURPLE="$(c purple '#bb9af7')"; CYAN="$(c cyan '#7dcfff')"
ORANGE="$(c orange '#ff9e64')"; FG2="$(c fg2 '#565f89')"

ic() { [ "$nerd" = "on" ] && printf '%s' "$1" || printf '%s' "$2"; }

# ---- cpu (delta over the previous sample) ---------------------------------
state_dir="${XDG_RUNTIME_DIR:-/tmp}/tmux-ultimate"
mkdir -p "$state_dir" 2>/dev/null || state_dir="/tmp"
cpu_file="$state_dir/widgets.cpu"
cpu="–"
if read -r _ u n s i iw irq sirq steal _ < /proc/stat; then
  idle=$((i + iw))
  total=$((u + n + s + i + iw + irq + sirq + steal))
  if [ -r "$cpu_file" ] && read -r pt pi < "$cpu_file"; then
    dt=$((total - pt)); di=$((idle - pi))
    [ "$dt" -gt 0 ] && cpu="$(( (100 * (dt - di)) / dt ))%"
  fi
  printf '%s %s\n' "$total" "$idle" > "$cpu_file" 2>/dev/null || true
fi

mem="$(awk '/MemTotal/{t=$2}/MemAvailable/{a=$2}END{if(t>0)printf "%d%%",(100*(t-a))/t;else print "–"}' /proc/meminfo 2>/dev/null || printf '–')"
load="$(cut -d' ' -f1 /proc/loadavg 2>/dev/null || printf '–')"
disk="$(df -h "$HOME" 2>/dev/null | awk 'NR==2{print $5}' || true)"

# ---- git branch ------------------------------------------------------------
git_part=""
if command -v git >/dev/null 2>&1 && git -C "$pane_path" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  branch="$(git -C "$pane_path" branch --show-current 2>/dev/null || true)"
  if [ -n "$branch" ]; then
    dirty="$(git -C "$pane_path" status --porcelain 2>/dev/null | sed -n '1p')"
    gi="$(ic $'\uf126' '§')"
    git_part=" #[fg=$PURPLE]${gi} ${branch}${dirty:+ #[fg=$ORANGE]*}"
  fi
fi

# ---- battery (only when one exists) ---------------------------------------
bat_part=""
for bp in /sys/class/power_supply/BAT*; do
  [ -d "$bp" ] || continue
  cap="$(cat "$bp/capacity" 2>/dev/null || printf '?')"
  bi="$(ic $'\uf240' 'bat')"
  bat_part=" #[fg=$GREEN]${bi} ${cap}%"
  break
done

out=""
out+=" #[fg=$CYAN]$(ic $'\uf2db' 'cpu') ${cpu}"
out+=" #[fg=$GREEN]$(ic $'\uefc5' 'mem') ${mem}"
[ -n "$disk" ] && out+=" #[fg=$YELLOW]$(ic $'\uf0a0' 'dsk') ${disk}"
out+=" #[fg=$ORANGE]$(ic $'\uf012' 'lod') ${load}"
out+="$git_part$bat_part"
out+=" #[fg=$FG2]$(ic $'\uf007' '')$(id -un)@$(hostname -s)"
out+=" #[fg=$ACCENT]$(ic $'\uf017' '')$(date +%H:%M)"
printf '%s' "$out"
