#!/usr/bin/env bash
# One-command online installer for tmux-ultimate.
#
#   bash -c "$(curl -fsSL https://raw.githubusercontent.com/EsamLasheen/tmux-ultimate/master/bootstrap.sh)"
#
# Clones (or updates) the repository, then delegates to install.sh which
# backs up, installs, validates and applies everything. Safe to re-run.
set -euo pipefail

repo_url="${TMUX_ULTIMATE_REPO:-https://github.com/EsamLasheen/tmux-ultimate.git}"
target="${TMUX_ULTIMATE_DIR:-$HOME/tmux-ultimate}"

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "error: missing required command: $1" >&2
    exit 1
  }
}

need git
need tmux

if [ ! -d "$target/.git" ]; then
  if [ -e "$target" ]; then
    echo "error: $target already exists but is not a git checkout." >&2
    echo "move it away or set TMUX_ULTIMATE_DIR to another path" >&2
    exit 1
  fi
  echo "cloning tmux-ultimate -> $target"
  git clone --depth 1 "$repo_url" "$target"
else
  echo "updating tmux-ultimate -> $target"
  git -C "$target" pull --ff-only
fi

exec bash "$target/install.sh"