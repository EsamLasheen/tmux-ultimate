# Tokyo Night theme for tmux-ultimate. High-contrast, zero dependencies,
# with automatic Nerd Font icon support and a graceful plain-glyph fallback.

# Detect Nerd Fonts asynchronously and store the result in @nerd_font.
# Override manually in local.tmux:  set -g @nerd_font "on"
run-shell -b '~/.tmux/scripts/tmux-font-detect.sh'

# ---- palette (Tokyo Night) -----------------------------------------------
# bg0=#1a1b26 bg1=#24283b bg2=#16161e
# fg0=#c0caf5 fg1=#a9b1d6 fg2=#565f89
# blue=#7aa2f7 cyan=#7dcfff green=#9ece6a yellow=#e0af68
# red=#f7768e purple=#bb9af7 orange=#ff9e64

set -g status-style "bg=#1a1b26,fg=#a9b1d6"
set -g status-justify left
set -g status-position bottom
set -g status-left-length 80
set -g status-right-length 240

# ---- left: session + host + window count ----------------------------------
set -g status-left \
  "#[bg=#7aa2f7,fg=#15161e,bold] #(~/.tmux/scripts/tmux-icon.sh .session '#{@nerd_font}') #S \
#[bg=#24283b,fg=#7aa2f7] #(~/.tmux/scripts/tmux-icon.sh .host '#{@nerd_font}') \
#[fg=#a9b1d6]#H \
#[bg=#1a1b26,fg=#565f89] #{session_windows}w "

# ---- right: prefix/zoom/sync indicators + system stats --------------------
# Note: style directives inside #{?...} conditionals must avoid commas,
# or tmux misparses the conditional and renders the format as literal text.
set -g status-right \
  "#{?client_prefix,#[bg=#bb9af7]#[fg=#15161e]#[bold] #(~/.tmux/scripts/tmux-icon.sh .prefix '#{@nerd_font}') PREFIX #[default],}"\
"#{?window_zoomed_flag,#[fg=#e0af68]#[bold] #(~/.tmux/scripts/tmux-icon.sh .zoom '#{@nerd_font}')ZOOM ,}"\
"#{?pane_synchronized,#[bg=#f7768e]#[fg=#15161e]#[bold] #(~/.tmux/scripts/tmux-icon.sh .sync '#{@nerd_font}') SYNC #[default],}"\
"#(~/.tmux/scripts/tmux-status-right.sh '#{pane_current_path}' '#{@nerd_font}')"

# ---- windows: numbered tabs with live command icons -----------------------
setw -g window-status-separator ""
setw -g window-status-format \
  "#[bg=#1a1b26,fg=#565f89] #I #[fg=#a9b1d6]#W#{?window_activity_flag,#[fg=#e0af68]!,}#{?window_bell_flag,#[fg=#f7768e]!,} "
setw -g window-status-current-format \
  "#[bg=#24283b,fg=#7aa2f7,bold] #I#{?#{==:#{@nerd_font},on}, #(~/.tmux/scripts/tmux-icon.sh '#{pane_current_command}' on),} \
#[fg=#c0caf5]#W#{?window_activity_flag,#[fg=#e0af68]!,}#{?window_bell_flag,#[fg=#f7768e]!,} "
setw -g window-status-activity-style "fg=#e0af68,bold"
setw -g window-status-bell-style "fg=#f7768e,bold"
setw -g window-status-last-style "fg=#7dcfff"

# ---- panes: top border with icon + index + command + path ------------------
setw -g pane-border-status top
setw -g pane-border-format \
  "#{?#{==:#{@nerd_font},on}, #(~/.tmux/scripts/tmux-icon.sh '#{pane_current_command}' on),} #[fg=#7aa2f7]#I #[fg=#a9b1d6]#{pane_current_command} #[fg=#565f89]#{b:pane_current_path}#{?pane_active,,#[fg=#3b4261] inactive}"
setw -g pane-border-style "fg=#3b4261"
setw -g pane-active-border-style "fg=#7aa2f7"

# ---- interaction styles ----------------------------------------------------
setw -g mode-style "bg=#7aa2f7,fg=#15161e,bold"
set -g message-style "bg=#7aa2f7,fg=#15161e,bold"
set -g message-command-style "bg=#bb9af7,fg=#15161e,bold"
set -g copy-mode-match-style "bg=#3b4261,fg=#e0af68"
set -g copy-mode-current-match-style "bg=#e0af68,fg=#15161e,bold"
set -g copy-mode-mark-style "bg=#7aa2f7,fg=#15161e"
set -g popup-border-style "fg=#7aa2f7"
if-shell -b 'tmux -V | awk "{split(\$2,a,\".\"); exit !(a[1]>3 || (a[1]==3 && a[2]>=5))}"' 'set -g popup-active-border-style "fg=#9ece6a"'
set -g display-panes-colour "#bb9af7"
set -g display-panes-active-colour "#7aa2f7"
