#!/usr/bin/env bash
set -euo pipefail

command -v tmux >/dev/null 2>&1 || exit 0

uid="$(id -u)"
runtime="/run/user/$uid"

if [ -d "$runtime" ] && [ -O "$runtime" ]; then
  tmux set-environment -g XDG_RUNTIME_DIR "$runtime" 2>/dev/null || true
  if [ -S "$runtime/bus" ]; then
    tmux set-environment -g DBUS_SESSION_BUS_ADDRESS "unix:path=$runtime/bus" 2>/dev/null || true
  else
    tmux set-environment -gu DBUS_SESSION_BUS_ADDRESS 2>/dev/null || true
  fi
else
  tmux set-environment -gu XDG_RUNTIME_DIR 2>/dev/null || true
  tmux set-environment -gu DBUS_SESSION_BUS_ADDRESS 2>/dev/null || true
fi

tmux set-environment -g HOME "$HOME" 2>/dev/null || true
tmux set-environment -g PWD "$HOME" 2>/dev/null || true
tmux set-environment -g USER "$(id -un)" 2>/dev/null || true
tmux set-environment -g LOGNAME "$(id -un)" 2>/dev/null || true
tmux set-environment -g SHELL "${SHELL:-/bin/bash}" 2>/dev/null || true
tmux set-environment -gu is_vim 2>/dev/null || true

tmux show-environment -g 2>/dev/null |
  sed -n 's/^\([^=-][^=]*\)=.*/\1/p' |
  while IFS= read -r name; do
    case "$name" in
      *TOKEN*|*SECRET*|*PASSWORD*|*PASSWD*|*CREDENTIAL*|*PRIVATE*|*API_KEY*|GITHUB_*|GH_*|OPENAI_*|ANTHROPIC_*|AWS_*|GOOGLE_*|AZURE_*|CLOUDFLARE_*)
        tmux set-environment -gu "$name" 2>/dev/null || true
        ;;
    esac
  done
