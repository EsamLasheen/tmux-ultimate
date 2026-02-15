#!/usr/bin/env bash
# Startup dashboard — shown when no arguments given to tmux
clear

CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
DIM='\033[2m'
BOLD='\033[1m'
NC='\033[0m'

echo ""
echo -e "${MAGENTA}${BOLD}"
cat << 'LOGO'
  ╔╦╗╔╦╗╦ ╦═╗ ╦
   ║ ║║║║ ║╔╩╦╝
   ╩ ╩ ╩╚═╝╩ ╚═  ULTIMATE
LOGO
echo -e "${NC}"

# System info
echo -e "  ${CYAN}${BOLD}System${NC}"
echo -e "  ${DIM}├─${NC} ${YELLOW}Host:${NC}     $(hostname)"
echo -e "  ${DIM}├─${NC} ${YELLOW}User:${NC}     $(whoami)"
echo -e "  ${DIM}├─${NC} ${YELLOW}OS:${NC}       $(uname -sr)"
echo -e "  ${DIM}├─${NC} ${YELLOW}Uptime:${NC}   $(uptime -p 2>/dev/null || uptime | awk -F'up ' '{print $2}' | awk -F',' '{print $1}')"
echo -e "  ${DIM}├─${NC} ${YELLOW}Shell:${NC}    $SHELL"
echo -e "  ${DIM}└─${NC} ${YELLOW}Tmux:${NC}     $(tmux -V)"
echo ""

# Existing sessions
sessions=$(tmux list-sessions 2>/dev/null)
if [ -n "$sessions" ]; then
  count=$(echo "$sessions" | wc -l)
  echo -e "  ${GREEN}${BOLD}Active Sessions (${count})${NC}"
  echo "$sessions" | while IFS= read -r line; do
    name=$(echo "$line" | cut -d: -f1)
    windows=$(echo "$line" | grep -oP '\d+ windows?' || echo "")
    echo -e "  ${DIM}├─${NC} ${BLUE}${name}${NC}  ${DIM}(${windows})${NC}"
  done
  echo ""
fi

# Quick tips
echo -e "  ${MAGENTA}${BOLD}Quick Start${NC}"
echo -e "  ${DIM}├─${NC} Prefix:        ${CYAN}Ctrl+a${NC}"
echo -e "  ${DIM}├─${NC} Popup term:    ${CYAN}Prefix + t${NC}"
echo -e "  ${DIM}├─${NC} Session pick:  ${CYAN}Prefix + s${NC}"
echo -e "  ${DIM}├─${NC} IDE layout:    ${CYAN}Prefix + I${NC}"
echo -e "  ${DIM}├─${NC} Right-click:   ${CYAN}Prefix + ;${NC}"
echo -e "  ${DIM}└─${NC} Reload conf:   ${CYAN}Prefix + r${NC}"
echo ""
echo -e "  ${DIM}─────────────────────────────────${NC}"
echo ""

exec $SHELL
