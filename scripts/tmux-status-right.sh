#!/usr/bin/env bash
set -euo pipefail

state_dir="${XDG_RUNTIME_DIR:-/tmp}/tmux-ultimate"
mkdir -p "$state_dir" 2>/dev/null || state_dir="/tmp"
chmod 700 "$state_dir" 2>/dev/null || true
cpu_file="$state_dir/cpu.stat"

read -r _ u n s i iw irq sirq steal _ < /proc/stat
idle=$((i + iw))
total=$((u + n + s + i + iw + irq + sirq + steal))
cpu="n/a"
if [ -r "$cpu_file" ]; then
  read -r last_total last_idle < "$cpu_file" || true
  dt=$((total - ${last_total:-0}))
  di=$((idle - ${last_idle:-0}))
  if [ "$dt" -gt 0 ]; then
    cpu="$(( (100 * (dt - di)) / dt ))%"
  fi
fi
printf '%s %s\n' "$total" "$idle" > "$cpu_file" 2>/dev/null || true

mem="$(awk '/MemTotal:/ {t=$2} /MemAvailable:/ {a=$2} END {if (t>0) printf "%d%%", (100*(t-a))/t; else print "n/a"}' /proc/meminfo)"
load="$(cut -d' ' -f1-3 /proc/loadavg)"
disk="$(df -h "$HOME" 2>/dev/null | awk 'NR==2 {print $5}')"
git_part=""
if command -v git >/dev/null 2>&1 && git -C "${1:-$PWD}" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  branch="$(git -C "${1:-$PWD}" branch --show-current 2>/dev/null || true)"
  dirty="$(git -C "${1:-$PWD}" status --porcelain 2>/dev/null | sed -n '1p')"
  [ -n "$branch" ] && git_part=" git:${branch}${dirty:+*}"
fi

printf 'cpu:%s mem:%s disk:%s load:%s%s #[fg=#8aa1c1]%s@%s %%H:%%M' "$cpu" "$mem" "$disk" "$load" "$git_part" "$(id -un)" "$(hostname -s)"
