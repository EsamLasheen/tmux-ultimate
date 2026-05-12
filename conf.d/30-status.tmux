# Low-overhead status line. One combined script avoids many forked helpers.

set -g status on
set -g status-interval 10
set -g status-position bottom
set -g status-justify left
set -g status-left-length 60
set -g status-right-length 180
set -g status-style "bg=#20242f,fg=#d7dae0"
set -g status-left "#[bg=#2d6cdf,fg=white,bold] #S #[bg=#20242f,fg=#8aa1c1] #{session_windows}w "
set -g status-right "#{?pane_synchronized,#[fg=#ff6b6b] sync ,}#{?client_prefix,#[fg=#ffd166] prefix ,}#(~/.tmux/scripts/tmux-status-right.sh '#{pane_current_path}')"

setw -g pane-border-status top
setw -g pane-border-format " #{pane_index}:#{pane_current_command} #{?pane_active,*,} "
setw -g pane-border-style "fg=#4b5563"
setw -g pane-active-border-style "fg=#2d6cdf"
setw -g window-status-separator " "
setw -g window-status-format "#[fg=#8aa1c1]#I:#W#{?window_activity_flag,!,}"
setw -g window-status-current-format "#[fg=white,bg=#2d6cdf,bold] #I:#W "
setw -g mode-style "bg=#2d6cdf,fg=white"
set -g message-style "bg=#2d6cdf,fg=white"
