#!/usr/bin/env bash
# Battery status with icon
bat_path="/sys/class/power_supply/BAT0"
if [ ! -d "$bat_path" ]; then
  # Try BAT1
  bat_path="/sys/class/power_supply/BAT1"
fi
if [ ! -d "$bat_path" ]; then
  # No battery (server/desktop) — show plug icon
  echo "#[fg=#00ff9f]󰚥"
  exit 0
fi

capacity=$(cat "$bat_path/capacity" 2>/dev/null || echo "0")
status=$(cat "$bat_path/status" 2>/dev/null || echo "Unknown")

# Icon based on level + charging
if [ "$status" = "Charging" ]; then
  icon="󰂄"
  color="#00ff9f"
elif [ "$capacity" -ge 80 ]; then icon="󰁹"; color="#00ff9f"
elif [ "$capacity" -ge 60 ]; then icon="󰂀"; color="#7aa2f7"
elif [ "$capacity" -ge 40 ]; then icon="󰁾"; color="#ffe700"
elif [ "$capacity" -ge 20 ]; then icon="󰁻"; color="#ff9e64"
else                               icon="󰂃"; color="#ff5555"
fi

echo "#[fg=${color}]${icon} ${capacity}%"
