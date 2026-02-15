#!/usr/bin/env bash
# CPU usage with color-coded bar
cpu=$(top -bn1 2>/dev/null | grep "Cpu(s)" | awk '{print int($2 + $4)}')
if [ -z "$cpu" ]; then
  cpu=$(vmstat 1 2 2>/dev/null | tail -1 | awk '{print 100 - $15}')
fi
[ -z "$cpu" ] && cpu=0

if   [ "$cpu" -ge 80 ]; then color="#ff5555"   # red
elif [ "$cpu" -ge 50 ]; then color="#ff9e64"   # orange
elif [ "$cpu" -ge 25 ]; then color="#ffe700"   # yellow
else                          color="#00ff9f"   # green
fi

# Build mini bar (8 blocks)
filled=$(( cpu * 8 / 100 ))
bar=""
for i in $(seq 1 8); do
  if [ "$i" -le "$filled" ]; then bar="${bar}█"; else bar="${bar}░"; fi
done

echo "#[fg=${color}] ${bar} ${cpu}%"
