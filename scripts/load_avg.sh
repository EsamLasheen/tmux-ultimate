#!/usr/bin/env bash
# System load average with core count context
cores=$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 1)
read -r load1 load5 load15 _ < /proc/loadavg 2>/dev/null

[ -z "$load1" ] && { echo "#[fg=#565f89]󰊚 N/A"; exit 0; }

# Color based on load relative to cores
load_int=$(awk "BEGIN {printf \"%d\", $load1 * 100}")
threshold=$(( cores * 100 ))

if   [ "$load_int" -ge "$threshold" ]; then color="#ff5555"
elif [ "$load_int" -ge $(( threshold * 75 / 100 )) ]; then color="#ff9e64"
elif [ "$load_int" -ge $(( threshold * 50 / 100 )) ]; then color="#ffe700"
else color="#00ff9f"
fi

echo "#[fg=${color}]󰊚 ${load1} ${load5} ${load15}"
