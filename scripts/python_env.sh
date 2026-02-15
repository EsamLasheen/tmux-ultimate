#!/usr/bin/env bash
# Show Python venv name + version if active
pane_path="$1"
[ -z "$pane_path" ] && pane_path="$HOME"

# Check for venv
venv_name=""
if [ -n "$VIRTUAL_ENV" ]; then
  venv_name=$(basename "$VIRTUAL_ENV")
elif [ -d "$pane_path/.venv" ] || [ -d "$pane_path/venv" ]; then
  venv_name="venv"
elif [ -f "$pane_path/requirements.txt" ] || [ -f "$pane_path/pyproject.toml" ] || [ -f "$pane_path/setup.py" ]; then
  :  # Python project but no venv
else
  exit 0
fi

py_ver=$(python3 --version 2>/dev/null | awk '{print $2}')
[ -z "$py_ver" ] && exit 0

if [ -n "$venv_name" ]; then
  echo "#[fg=#ffe700]󰌠 ${py_ver} #[fg=#565f89](${venv_name})"
else
  echo "#[fg=#ffe700]󰌠 ${py_ver}"
fi
