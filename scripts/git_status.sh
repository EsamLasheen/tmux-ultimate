#!/usr/bin/env bash
# Git branch + dirty status for the active pane's directory
pane_path="$1"
[ -z "$pane_path" ] && pane_path="$HOME"

cd "$pane_path" 2>/dev/null || exit 0

# Check if inside a git repo
branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
[ -z "$branch" ] && exit 0

# Check dirty status
dirty=""
if ! git diff --quiet 2>/dev/null || ! git diff --cached --quiet 2>/dev/null; then
  dirty=" ●"
fi

# Count ahead/behind
ahead=$(git rev-list --count @{upstream}..HEAD 2>/dev/null || echo "0")
behind=$(git rev-list --count HEAD..@{upstream} 2>/dev/null || echo "0")
sync=""
[ "$ahead" -gt 0 ]  && sync="${sync} ↑${ahead}"
[ "$behind" -gt 0 ] && sync="${sync} ↓${behind}"

if [ -n "$dirty" ]; then
  color="#ff9e64"
else
  color="#00ff9f"
fi

echo "#[fg=${color}] ${branch}${dirty}${sync}"
