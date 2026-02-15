#!/usr/bin/env bash
# Show Node.js version if in a Node project directory
pane_path="$1"
[ -z "$pane_path" ] && pane_path="$HOME"

# Check if we're in a node project
[ -f "$pane_path/package.json" ] || [ -f "$pane_path/node_modules/.package-lock.json" ] || exit 0

node_ver=$(node -v 2>/dev/null)
[ -z "$node_ver" ] && exit 0

echo "#[fg=#00ff9f]󰎙 ${node_ver}"
