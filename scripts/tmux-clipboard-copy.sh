#!/usr/bin/env bash
set -euo pipefail

if command -v wl-copy >/dev/null 2>&1; then
  exec wl-copy
fi
if command -v xclip >/dev/null 2>&1; then
  exec xclip -in -selection clipboard
fi
if command -v xsel >/dev/null 2>&1; then
  exec xsel --clipboard --input
fi

# Fallback for SSH terminals that support OSC 52.
data="$(base64 | tr -d '\n')"
printf '\033]52;c;%s\a' "$data" > /dev/tty 2>/dev/null || true
