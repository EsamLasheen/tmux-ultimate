#!/usr/bin/env bash
# Disk usage for root partition with color-coded bar
read -r size used avail pct <<< "$(df -h / 2>/dev/null | awk 'NR==2 {print $2, $3, $4, int($5)}')"
[ -z "$pct" ] && { echo "#[fg=#565f89]󰋊 N/A"; exit 0; }

if   [ "$pct" -ge 90 ]; then color="#ff5555"
elif [ "$pct" -ge 70 ]; then color="#ff9e64"
elif [ "$pct" -ge 50 ]; then color="#ffe700"
else                          color="#00ff9f"
fi

filled=$(( pct * 8 / 100 ))
bar=""
for i in $(seq 1 8); do
  if [ "$i" -le "$filled" ]; then bar="${bar}█"; else bar="${bar}░"; fi
done

echo "#[fg=${color}]󰋊 ${bar} ${used}/${size}"
