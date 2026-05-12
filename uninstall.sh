#!/usr/bin/env bash
set -euo pipefail

if systemctl --user status >/dev/null 2>&1; then
  systemctl --user disable --now tmux-ultimate.service tmux-ultimate-snapshot.timer 2>/dev/null || true
fi

echo "tmux-ultimate user units disabled when possible."
echo "Restore a backup from ~/.tmux/backups/install-* with:"
echo "  tar -C \$HOME -xzf ~/.tmux/backups/install-*/.tmux.conf.tar.gz"
echo
echo "No files were removed automatically. This preserves recovery data."
