#!/usr/bin/env bash
# System uptime — compact format
up=$(uptime -p 2>/dev/null | sed 's/up //')
[ -z "$up" ] && up=$(uptime | awk -F'up ' '{print $2}' | awk -F',' '{print $1}')
echo "#[fg=#7aa2f7]󰔛 ${up}"
