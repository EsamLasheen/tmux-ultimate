# Keyboard workflow.

bind r source-file ~/.tmux.conf \; display-message "tmux config reloaded"

bind c new-window -c "#{pane_current_path}"
bind C new-window
bind n next-window
bind p previous-window
bind -n M-1 select-window -t 1
bind -n M-2 select-window -t 2
bind -n M-3 select-window -t 3
bind -n M-4 select-window -t 4
bind -n M-5 select-window -t 5
bind -n M-6 select-window -t 6
bind -n M-7 select-window -t 7
bind -n M-8 select-window -t 8
bind -n M-9 select-window -t 9

bind | split-window -h -c "#{pane_current_path}"
bind \\ split-window -h -c "#{pane_current_path}"
bind - split-window -v -c "#{pane_current_path}"
bind _ split-window -v -c "#{pane_current_path}"
unbind '"'
unbind %

bind h select-pane -L
bind j select-pane -D
bind k select-pane -U
bind l select-pane -R
bind -n M-Left select-pane -L
bind -n M-Right select-pane -R
bind -n M-Up select-pane -U
bind -n M-Down select-pane -D

bind -r H resize-pane -L 5
bind -r J resize-pane -D 5
bind -r K resize-pane -U 5
bind -r L resize-pane -R 5

bind x confirm-before -p "kill pane #P? (y/n)" kill-pane
bind X confirm-before -p "kill window #W? (y/n)" kill-window
bind Q confirm-before -p "kill session #S? (y/n)" kill-session
bind z resize-pane -Z
bind Space next-layout
bind S setw synchronize-panes \; display-message "#{?pane_synchronized,sync on,sync off}"

bind s choose-tree -Zs
bind w choose-tree -Zw
bind ( switch-client -p
bind ) switch-client -n

bind Enter copy-mode
bind v copy-mode
bind P paste-buffer
bind b choose-buffer
bind -T copy-mode-vi v send-keys -X begin-selection
bind -T copy-mode-vi C-v send-keys -X rectangle-toggle
bind -T copy-mode-vi y send-keys -X copy-pipe-and-cancel "~/.tmux/scripts/tmux-clipboard-copy.sh"
bind -T copy-mode-vi MouseDragEnd1Pane send-keys -X copy-pipe-and-cancel "~/.tmux/scripts/tmux-clipboard-copy.sh"
bind -T copy-mode-vi Escape send-keys -X cancel

bind F12 switch-client -T off \; set prefix None \; set status-style "bg=black,fg=colour244" \; display-message "outer tmux keys disabled; press F12 again"
bind -T off F12 set -u prefix \; switch-client -T root \; source-file ~/.tmux.conf \; display-message "outer tmux keys enabled"
