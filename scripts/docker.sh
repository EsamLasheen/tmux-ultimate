#!/usr/bin/env bash
# Docker container count with status breakdown
# Cached for 10 seconds to avoid hammering the Docker socket

CACHE_FILE="/tmp/tmux_docker_cache"
CACHE_MAX_AGE=10

if [ -f "$CACHE_FILE" ]; then
  cache_age=$(( $(date +%s) - $(stat -c %Y "$CACHE_FILE" 2>/dev/null || echo 0) ))
  if [ "$cache_age" -lt "$CACHE_MAX_AGE" ]; then
    cat "$CACHE_FILE"
    exit 0
  fi
fi

if ! command -v docker &>/dev/null; then
  echo "" > "$CACHE_FILE"
  exit 0
fi

running=$(docker ps -q 2>/dev/null | wc -l)
total=$(docker ps -aq 2>/dev/null | wc -l)
stopped=$(( total - running ))

if [ "$total" -eq 0 ]; then
  result="#[fg=#565f89]󰡨 0"
elif [ "$running" -gt 0 ]; then
  result="#[fg=#00e5ff]󰡨 ${running}#[fg=#565f89]/${total}"
else
  result="#[fg=#ff9e64]󰡨 0/${total}"
fi

echo "$result" > "$CACHE_FILE"
echo "$result"
