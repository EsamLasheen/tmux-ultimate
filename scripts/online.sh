#!/usr/bin/env bash
# Network status indicator with caching (check every 30s)
CACHE_FILE="/tmp/tmux_online_cache"
CACHE_MAX_AGE=30

if [ -f "$CACHE_FILE" ]; then
  cache_age=$(( $(date +%s) - $(stat -c %Y "$CACHE_FILE" 2>/dev/null || echo 0) ))
  if [ "$cache_age" -lt "$CACHE_MAX_AGE" ]; then
    cat "$CACHE_FILE"
    exit 0
  fi
fi

if ping -c1 -W1 1.1.1.1 &>/dev/null; then
  result="#[fg=#00ff9f]󰤨"
else
  result="#[fg=#ff5555]󰤭"
fi

echo "$result" > "$CACHE_FILE"
echo "$result"
