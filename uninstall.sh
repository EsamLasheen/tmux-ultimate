#!/usr/bin/env bash
# Uninstall tmux-ultimate and restore backups if available

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${RED}Uninstalling tmux-ultimate...${NC}"
echo ""

# Find most recent backup
backup=$(ls -t "$HOME/.tmux.conf.backup."* 2>/dev/null | head -1)

if [ -n "$backup" ]; then
  echo -e "${YELLOW}Restoring backup: $backup${NC}"
  cp "$backup" "$HOME/.tmux.conf"
else
  echo -e "${YELLOW}No backup found. Removing .tmux.conf${NC}"
  rm -f "$HOME/.tmux.conf"
fi

echo -e "${GREEN}Done. You may also want to:${NC}"
echo "  - Remove plugins: rm -rf ~/.tmux/plugins"
echo "  - Remove scripts: rm -rf ~/.tmux/scripts"
echo "  - Remove sessions: rm -rf ~/.tmux/sessions"
echo "  - Remove logs: rm -rf ~/tmux-logs"
