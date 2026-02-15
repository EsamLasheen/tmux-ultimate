#!/usr/bin/env bash
# RAM usage with color-coded bar
read -r total used <<< "$(free -m 2>/dev/null | awk '/^Mem:/ {print $2, $3}')"
if [ -z "$total" ] || [ "$total" -eq 0 ]; then
  echo "#[fg=#565f89] N/A"
  exit 0
fi

pct=$(( used * 100 / total ))
used_gb=$(awk "BEGIN {printf \"%.1f\", $used/1024}")
total_gb=$(awk "BEGIN {printf \"%.1f\", $total/1024}")

if   [ "$pct" -ge 80 ]; then color="#ff5555"
elif [ "$pct" -ge 50 ]; then color="#ff9e64"
elif [ "$pct" -ge 25 ]; then color="#ffe700"
else                          color="#00ff9f"
fi

filled=$(( pct * 8 / 100 ))
bar=""
for i in $(seq 1 8); do
  if [ "$i" -le "$filled" ]; then bar="${bar}█"; else bar="${bar}░"; fi
done

echo "#[fg=${color}]󰍛 ${bar} ${used_gb}/${total_gb}G"
