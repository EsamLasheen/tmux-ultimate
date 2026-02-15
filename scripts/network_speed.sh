#!/usr/bin/env bash
# Network speed monitor — shows RX/TX rates
# Uses /sys/class/net stats, sampled over 1 second via cache diffs

IFACE=""
CACHE_FILE="/tmp/tmux_netspeed_cache"

# Auto-detect primary interface
for iface in $(ls /sys/class/net/ 2>/dev/null); do
  [ "$iface" = "lo" ] && continue
  state=$(cat "/sys/class/net/$iface/operstate" 2>/dev/null)
  if [ "$state" = "up" ]; then
    IFACE="$iface"
    break
  fi
done

[ -z "$IFACE" ] && { echo "#[fg=#565f89]󰛵 --"; exit 0; }

rx_now=$(cat "/sys/class/net/$IFACE/statistics/rx_bytes" 2>/dev/null || echo 0)
tx_now=$(cat "/sys/class/net/$IFACE/statistics/tx_bytes" 2>/dev/null || echo 0)
ts_now=$(date +%s)

if [ -f "$CACHE_FILE" ]; then
  read -r rx_prev tx_prev ts_prev < "$CACHE_FILE"
  dt=$(( ts_now - ts_prev ))
  [ "$dt" -le 0 ] && dt=1

  rx_rate=$(( (rx_now - rx_prev) / dt ))
  tx_rate=$(( (tx_now - tx_prev) / dt ))

  # Human-readable
  format_rate() {
    local rate=$1
    if [ "$rate" -ge 1048576 ]; then
      echo "$(awk "BEGIN {printf \"%.1f\", $rate/1048576}")M"
    elif [ "$rate" -ge 1024 ]; then
      echo "$(awk "BEGIN {printf \"%.0f\", $rate/1024}")K"
    else
      echo "${rate}B"
    fi
  }

  rx_h=$(format_rate "$rx_rate")
  tx_h=$(format_rate "$tx_rate")

  echo "#[fg=#00e5ff]󰁝${rx_h} #[fg=#ff5ecf]󰁅${tx_h}"
else
  echo "#[fg=#565f89]󰛵 ..."
fi

echo "$rx_now $tx_now $ts_now" > "$CACHE_FILE"
