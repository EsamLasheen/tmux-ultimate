# Changelog

## 7.0.0 - 2026-08-18 "Hyperdrive"

- **Theme engine** (`scripts/tmux-theme.sh`): 12 built-in palettes applied to
  every surface (status line, powerline window tabs, pane borders, copy mode,
  messages, popups). Live-switch with no reload; choice persists across restarts.
  Themes: Tokyo Night, Catppuccin Mocha/Latte, Dracula, Gruvbox, Nord,
  Solarized, One Dark, Rosé Pine, Everforest, Kanagawa, Ayu.
- **Theme picker** (`prefix y`): fzf picker with a live palette-swatch preview.
- **Command palette** (`prefix C-p`): fuzzy launcher for every feature.
- **Session wizard** (`prefix N`): create sessions from templates (devops,
  webdev, python, sysadmin, ai, docker) or blank.
- **Theme-aware status widgets** (`scripts/tmux-widgets.sh`): cpu/mem/disk/load/
  git/battery/user/clock, colored to match the active theme.
- **URL grabber** (`prefix u`) and **system dashboard** (`prefix i`) popups.
- Icons & powerline glyphs render on the attaching terminal; default ON with a
  graceful plain-glyph fallback (`set -g @nerd_font off`).
- Self-installing fzf (`scripts/tmux-get-fzf.sh`) so fuzzy pickers work on any
  host without root.
- Plugins: added `extrakto` (fuzzy autocomplete) and `tmux-pomodoro-plus`;
  dropped `tmux-copycat` and `tmux-sidebar` (redundant with the fzf pickers and
  a persistent `C-f` conflict).
- Keybinding overrides (`conf.d/95-overrides.tmux`) applied after TPM so
  tmux-ultimate keys win over plugin defaults; snapshot restore moved to `M-r`
  (resurrect owns `C-r`).

## 6.0.0 - 2026-08-18

- Added Tokyo Night theme (`conf.d/35-theme.tmux`): high-contrast palette,
  live command icons in window tabs and pane borders, zoom/sync/prefix
  indicators in the status right.
- Added `tmux-font-detect.sh`: asynchronous Nerd Font detection stored in
  `@nerd_font`, with a plain-glyph fallback that renders in every font.
- Added `tmux-icon.sh`: zero-dependency icon mapper for ~60 commands and
  status symbols (including VPS operations: systemctl, journalctl, apt,
  curl, ansible, openssl, and more).
- Reworked `tmux-status-right.sh`: real clock via `date`, guarded `/proc/stat`
  read so a failed stat never blanks the status line.
- Fixed tmux format pitfalls in the theme: style directives inside `#{?...}`
  conditionals must avoid commas or tmux renders the format as literal text;
  command icons are now conditionally included only when Nerd Fonts are on,
  which removes stray double spaces in fallback mode.
- Removed `tmux-open` plugin: it errors on every attach on headless VPS
  systems without `xdg-open`. Added `tmux-logging` and `tmux-sidebar`.
- `install.sh` now starts the tmux server before applying configuration so
  TPM's command-line installer works on a fresh machine.

## 5.0.0 - 2026-05-12

- Replaced monolithic tmux config with modular `conf.d` architecture.
- Added environment sanitizer for leaked token-like variables and bad `su`
  runtime state.
- Added compressed snapshot rotation and restore helper.
- Added watchdog, doctor, plugin audit, and stale socket cleanup scripts.
- Added user systemd service and timer units.
- Added AI and monitor workspace helpers.
- Reduced status polling overhead with one combined status script.
- Disabled pane-content capture and terminal passthrough by default.
- Normalized existing plugin remotes to plain GitHub HTTPS.
- Added rollback, migration, recovery, and architecture documentation.
