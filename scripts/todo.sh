#!/usr/bin/env bash
# Quick TODO counter — reads from ~/todo.md or ~/TODO
# Shows count of unchecked items [ ] vs total

TODO_FILE=""
for f in "$HOME/todo.md" "$HOME/TODO" "$HOME/TODO.md" "$HOME/.todo"; do
  [ -f "$f" ] && { TODO_FILE="$f"; break; }
done

[ -z "$TODO_FILE" ] && exit 0

total=$(grep -cE '^\s*[-*] \[.\]' "$TODO_FILE" 2>/dev/null || echo 0)
done_count=$(grep -cE '^\s*[-*] \[x\]' "$TODO_FILE" 2>/dev/null || echo 0)
pending=$(( total - done_count ))

[ "$total" -eq 0 ] && exit 0

if [ "$pending" -eq 0 ]; then
  echo "#[fg=#00ff9f] ${done_count}/${total}"
else
  echo "#[fg=#ffe700] ${pending}#[fg=#565f89]/${total}"
fi
