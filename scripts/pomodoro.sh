#!/usr/bin/env bash
# Pomodoro timer — controlled via touch files
# Usage:
#   Start 25min work:   touch /tmp/tmux_pomo_work
#   Start 5min break:   touch /tmp/tmux_pomo_break
#   Stop:               rm -f /tmp/tmux_pomo_*

WORK_FILE="/tmp/tmux_pomo_work"
BREAK_FILE="/tmp/tmux_pomo_break"
WORK_DURATION=1500   # 25 min
BREAK_DURATION=300   # 5 min

now=$(date +%s)

if [ -f "$WORK_FILE" ]; then
  start=$(stat -c %Y "$WORK_FILE" 2>/dev/null || echo "$now")
  elapsed=$(( now - start ))
  remaining=$(( WORK_DURATION - elapsed ))
  if [ "$remaining" -le 0 ]; then
    rm -f "$WORK_FILE"
    echo "#[fg=#00ff9f,bold]🍅 DONE!"
  else
    min=$(( remaining / 60 ))
    sec=$(( remaining % 60 ))
    echo "#[fg=#ff5555,bold]🍅 $(printf '%02d:%02d' $min $sec)"
  fi
elif [ -f "$BREAK_FILE" ]; then
  start=$(stat -c %Y "$BREAK_FILE" 2>/dev/null || echo "$now")
  elapsed=$(( now - start ))
  remaining=$(( BREAK_DURATION - elapsed ))
  if [ "$remaining" -le 0 ]; then
    rm -f "$BREAK_FILE"
    echo "#[fg=#00ff9f,bold]☕ Break over!"
  else
    min=$(( remaining / 60 ))
    sec=$(( remaining % 60 ))
    echo "#[fg=#00e5ff,bold]☕ $(printf '%02d:%02d' $min $sec)"
  fi
else
  echo ""
fi
