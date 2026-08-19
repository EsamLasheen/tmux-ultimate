# tmux-ultimate

A production-grade, heavily-extended tmux configuration for VPS and
long-running terminal work. Modular, recoverable, and secure — but now with a
theme engine (12 palettes, powerline tabs), a fuzzy command palette, session
wizard, theme-aware status widgets, and a curated plugin suite. Built to be
fast, safe, and genuinely fun to use.

## Install

```bash
./install.sh
```

The installer:

- backs up existing tmux and shell files under `~/.tmux/backups/install-*`
- installs `tmux.conf` to `~/.tmux.conf`
- installs modules to `~/.config/tmux/conf.d`
- installs scripts to `~/.tmux/scripts`
- installs user systemd units to `~/.config/systemd/user`
- bootstraps the persistent `god` session

## Themes

12 palettes ship in `themes/` and are applied by the theme engine to every
surface: status line, powerline window tabs, pane borders, copy mode, messages
and popups. Switching is instant and persists across restarts.

![theme preview](assets/themes.svg)

| key | theme | key | theme |
| --- | --- | --- | --- |
| `tokyonight` | Tokyo Night | `onedark` | One Dark |
| `catppuccin-mocha` | Catppuccin Mocha | `rosepine` | Rosé Pine |
| `catppuccin-latte` | Catppuccin Latte (light) | `everforest` | Everforest |
| `dracula` | Dracula | `kanagawa` | Kanagawa |
| `gruvbox` | Gruvbox | `ayu` | Ayu Mirage |
| `nord` | Nord | `solarized` | Solarized Dark |

```bash
tmux-theme.sh list                 # show themes
tmux-theme.sh apply dracula        # apply one
tmux-theme.sh random               # surprise me
```

Or press `prefix y` for the fuzzy picker with a live palette preview. Pin a
theme in `local.tmux` with `set -g @theme "nord"`.

**Tab styles** — press `prefix Y` to cycle the window-tab look:
`pill` (powerline, default) → `solid` (flush blocks) → `minimal` (text).

**Per-project themes** — drop a `.tmux-theme` file in a project directory and
the theme follows you when you switch to a window there:

```bash
echo dracula > ~/src/myproj/.tmux-theme
```

Icons and powerline glyphs render on the **attaching** terminal, so they are on
by default. If your terminal has no [Nerd Font](https://www.nerdfonts.com),
the status line falls back to plain glyphs:

```bash
tmux set -g @nerd_font off
```

If the user systemd bus is available, it enables:

- `tmux-ultimate.service`
- `tmux-ultimate-snapshot.timer`

If the bus is unavailable, log in directly as the target user and run:

```bash
systemctl --user daemon-reload
systemctl --user enable --now tmux-ultimate.service tmux-ultimate-snapshot.timer
```

For reboot persistence without an active login, an administrator can enable
lingering:

```bash
sudo loginctl enable-linger "$USER"
```

## Key Bindings

Prefix is `Ctrl-a`.

**Core**
- `Prefix r`: reload config
- `Prefix C-p`: **command palette** (launch everything)
- `Prefix f`: fuzzy session picker
- `Prefix N`: new-session wizard (templates or blank)
- `Prefix y`: theme picker (live preview)

**Recovery & health**
- `Prefix R`: save a compressed recovery snapshot
- `Prefix M-r`: restore latest recovery snapshot
- `Prefix W`: run tmux doctor
- `Prefix i`: system dashboard popup

**Workspaces**
- `Prefix A`: create or attach the AI workspace
- `Prefix M`: create or attach the monitor workspace
- `Prefix t`: popup scratch tmux session
- `Prefix T`: popup system monitor (btop/htop)
- `Prefix g`: popup git UI or git log
- `Prefix u`: grab a URL from the pane scrollback
- `Prefix F12`: nested tmux protection toggle

**Plugins**
- `Prefix Tab`: extrakto fuzzy autocomplete from pane history
- `Prefix o` / `Prefix O`: pomodoro start / cancel
- `Prefix L`: toggle pane logging
- `F3`: tmux-fzf menu

## Plugins

Managed by [TPM](https://github.com/tmux-plugins/tpm). Install with
`prefix I`, update with `prefix U`.

- `tmux-resurrect` + `tmux-continuum` — save/restore sessions, auto-save
- `tmux-fzf` — fuzzy session/window/pane/command pickers (`F3`)
- `tmux-yank` — system clipboard integration
- `tmux-sessionist` — session management helpers
- `tmux-logging` — pane logging (`prefix L`)
- `extrakto` — fuzzy autocomplete from pane history (`prefix Tab`)
- `tmux-pomodoro-plus` — focus timer in the status line
- `vim-tmux-navigator` — seamless vim/tmux pane navigation

## Recovery

Snapshots are written to:

```text
~/.local/state/tmux-ultimate/snapshots/
```

The latest snapshot is symlinked as `latest.tar.gz`. Rotation keeps 48
snapshots by default. Override with:

```bash
export TMUX_SNAPSHOT_KEEP=96
```

Manual validation:

```bash
~/.tmux/scripts/tmux-doctor.sh
~/.tmux/scripts/tmux-snapshot.sh
~/.tmux/scripts/tmux-restore-latest.sh
```

## Security Defaults

- pane-content capture is off to avoid storing secrets in resurrect state
- tmux global environment is scrubbed of token-like variables
- `PWD` is corrected to `$HOME` when tmux was launched through root or `su`
- OSC 52 clipboard is restricted to tmux copy actions via `set-clipboard external`
- terminal passthrough is disabled unless explicitly enabled in local overrides
- state, logs, and snapshots are created with private permissions

## Local Overrides

Use either file for host-specific changes:

```text
~/.config/tmux/local.tmux
~/.tmux.local.conf
```

Example:

```tmux
set -g @feature_allow_passthrough "on"
set -g status-interval 5
```

## Repository Layout

```text
tmux.conf                  entrypoint
conf.d/                    modular tmux config
themes/                    color palettes for the theme engine
scripts/                   theme engine, widgets, pickers, recovery helpers
sessions/                  session workspace templates
systemd/user/              user service and timer units
shell/                     optional shell integration
rollback.sh                restore latest installer backup
```

## GitHub Safety

Do not store personal access tokens in this repository, tmux config, shell
startup files, or git remotes. Use `gh auth login` or a credential manager.
