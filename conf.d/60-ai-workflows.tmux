# AI and autonomous-agent workflow helpers. These create workspaces on demand.

bind A run-shell -b "~/.tmux/scripts/tmux-ai-workspace.sh #{pane_current_path}" \; display-message "ai workspace ready"
bind M run-shell -b "~/.tmux/scripts/tmux-monitor-workspace.sh" \; display-message "monitor workspace ready"
