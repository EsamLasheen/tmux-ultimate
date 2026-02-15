#!/usr/bin/env bash
# Weather with caching (updates every 30 min)
CACHE_FILE="/tmp/tmux_weather_cache"
CACHE_MAX_AGE=1800  # 30 minutes

# Check cache
if [ -f "$CACHE_FILE" ]; then
  cache_age=$(( $(date +%s) - $(stat -c %Y "$CACHE_FILE" 2>/dev/null || echo 0) ))
  if [ "$cache_age" -lt "$CACHE_MAX_AGE" ]; then
    cat "$CACHE_FILE"
    exit 0
  fi
fi

# Fetch weather (timeout 3s to not block tmux)
weather=$(curl -s --max-time 3 "wttr.in/?format=%c%t" 2>/dev/null | head -c 20)

if [ -n "$weather" ] && ! echo "$weather" | grep -qi "unknown\|error\|html"; then
  result="#[fg=#ffe700]${weather}"
  echo "$result" > "$CACHE_FILE"
  echo "$result"
else
  # Fallback if no internet
  [ -f "$CACHE_FILE" ] && cat "$CACHE_FILE" || echo "#[fg=#565f89]  --"
fi
