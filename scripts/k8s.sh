#!/usr/bin/env bash
# Kubernetes context & namespace indicator
# Cached for 5 seconds

CACHE_FILE="/tmp/tmux_k8s_cache"
CACHE_MAX_AGE=5

if [ -f "$CACHE_FILE" ]; then
  cache_age=$(( $(date +%s) - $(stat -c %Y "$CACHE_FILE" 2>/dev/null || echo 0) ))
  if [ "$cache_age" -lt "$CACHE_MAX_AGE" ]; then
    cat "$CACHE_FILE"
    exit 0
  fi
fi

command -v kubectl &>/dev/null || exit 0

ctx=$(kubectl config current-context 2>/dev/null)
[ -z "$ctx" ] && exit 0

ns=$(kubectl config view --minify --output 'jsonpath={..namespace}' 2>/dev/null)
[ -z "$ns" ] && ns="default"

# Shorten context name if too long
[ "${#ctx}" -gt 15 ] && ctx="${ctx:0:12}..."

result="#[fg=#7aa2f7]󱃾 ${ctx}#[fg=#565f89]:${ns}"
echo "$result" > "$CACHE_FILE"
echo "$result"
