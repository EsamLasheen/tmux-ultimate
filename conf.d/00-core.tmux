# Core runtime defaults. Tuned for Ubuntu VPS systems and tmux 3.2+.

set -g default-terminal "tmux-256color"
set -as terminal-overrides ',xterm*:Tc,*256col*:Tc'
set -as terminal-overrides ',*:Smulx=\E[4::%p1%dm'
set -as terminal-overrides ',*:Setulc=\E[58::2::%p1%{65536}%/%d::%p1%{256}%/%{255}%&%d::%p1%{255}%&%d%;m'

set -g prefix C-a
unbind C-b
bind C-a send-prefix

set -g mouse on
set -g history-limit 50000
set -g base-index 1
set -g pane-base-index 1
set -g renumber-windows on
set -s escape-time 10
set -g repeat-time 600
set -g focus-events on
set -g set-clipboard external
set -g display-time 2000
set -g display-panes-time 2000
set -g detach-on-destroy off
set -g destroy-unattached off
set -g exit-empty off
set -g status-keys emacs
set -g set-titles on
set -g set-titles-string '#S:#I.#P #{pane_current_command} #{pane_current_path}'

setw -g mode-keys vi
setw -g aggressive-resize off
setw -g automatic-rename on
setw -g automatic-rename-format '#{b:pane_current_path}'
setw -g monitor-activity on
setw -g monitor-bell on
setw -g remain-on-exit off
setw -g window-size latest

set -g @feature_allow_passthrough "off"
if -F '#{==:#{@feature_allow_passthrough},on}' 'set -g allow-passthrough on' 'set -g allow-passthrough off'

run-shell -b '~/.tmux/scripts/tmux-env-sanitize.sh'
