#!/usr/bin/env bash
set -euo pipefail

plugins="$HOME/.tmux/plugins"
mkdir -p "$plugins"
chmod 700 "$HOME/.tmux" "$plugins" 2>/dev/null || true

if [ ! -x "$plugins/tpm/tpm" ]; then
  rm -rf "$plugins/tpm.tmp"
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$plugins/tpm.tmp"
  mv "$plugins/tpm.tmp" "$plugins/tpm"
fi

if [ -x "$plugins/tpm/bin/install_plugins" ]; then
  "$plugins/tpm/bin/install_plugins"
fi

"$HOME/.tmux/scripts/tmux-plugin-audit.sh"
