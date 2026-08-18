#!/usr/bin/env bash
# System stats for the tmux-ultimate status right side.
#
# Usage: tmux-status-right.sh <pane-cwd> [on|off]
# "on" enables Nerd Font glyphs (see tmux-icon.sh / tmux-font-detect.sh).
#
# Emits: cpu mem disk load [git branch] [battery] user@host time
set -euo pipefail

case "${2:-}" in
  on|1|true) nerd=1 ;;
  *) nerd=0 ;;
esac

ic() { [ "$nerd" -eq 1 ] && printf "$1" || printf "$2"; }

state_dir="${XDG_RUNTIME_DIR:-/tmp}/tmux-ultimate"
mkdir -p "$state_dir" 2>/dev/null || state_dir="/tmp"
chmod 700 "$state_dir" 2>/dev/null || true
cpu_file="$state_dir/cpu.stat"

cpu="n/a"
if read -r _ u n s i iw irq sirq steal _ < /proc/stat; then
  idle=$((i + iw))
  total=$((u + n + s + i + iw + irq + sirq + steal))
  if [ -r "$cpu_file" ]; then
    read -r last_total last_idle < "$cpu_file" || true
    dt=$((total - ${last_total:-0}))
    di=$((idle - ${last_idle:-0}))
    if [ "$dt" -gt 0 ]; then
      cpu="$(( (100 * (dt - di)) / dt ))%"
    fi
  fi
  printf '%s %s\n' "$total" "$idle" > "$cpu_file" 2>/dev/null || true
fi

mem="$(awk '/MemTotal:/ {t=$2} /MemAvailable:/ {a=$2} END {if (t>0) printf "%d%%", (100*(t-a))/t; else print "n/a"}' /proc/meminfo)"
load="$(cut -d' ' -f1 /proc/loadavg)"
disk="$(df -h "$HOME" 2>/dev/null | awk 'NR==2 {print $5}')"

git_part=""
if command -v git >/dev/null 2>&1 && git -C "${1:-$PWD}" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  branch="$(git -C "${1:-$PWD}" branch --show-current 2>/dev/null || true)"
  dirty="$(git -C "${1:-$PWD}" status --porcelain 2>/dev/null | sed -n '1p')"
  if [ -n "$branch" ]; then
    bicon="$(ic '\uf126' '§')"
    git_part=" #[fg=#7aa2f7]${bicon}${branch}${dirty:+#[fg=#ff9e64]*}"
  fi
fi

bat_part=""
for bp in /sys/class/power_supply/BAT*; do
  [ -d "$bp" ] || continue
  cap="$(cat "$bp/capacity" 2>/dev/null || echo 0)"
  bicon="$(ic '\uf240' 'B')"
  bat_part=" #[fg=#9ece6a]${bicon} ${cap}%"
  break
done

cicon="$(ic '\uf2db' 'cpu')"
micon="$(ic '\uefc5' 'mem')"
dicon="$(ic '\uf0a0' 'disk')"
licon="$(ic '\uf012' 'load')"
ticon="$(ic '\uf017' '')"

printf ' #[fg=#7dcfff]%s %s #[fg=#9ece6a]%s %s #[fg=#e0af68]%s %s #[fg=#bb9af7]%s %s%s%s #[fg=#565f89]%s@%s %s%s' \
  "$cicon" "$cpu" "$micon" "$mem" "$dicon" "$disk" "$licon" "$load" \
  "$git_part" "$bat_part" "$(id -un)" "$(hostname -s)" "$ticon" "$(date +%H:%M)"
