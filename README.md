# tmux-ultimate

Production-oriented tmux configuration for VPS and long-running terminal work.
The current architecture is modular, recoverable, and conservative by default:
security and persistence are prioritized over visual effects.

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

## Theme

The status line uses the Tokyo Night palette (`conf.d/35-theme.tmux`) with
zero dependencies. Nerd Font glyphs are enabled automatically when any Nerd
Font is installed on the system (`fc-list`); otherwise the status line falls
back to plain glyphs that render in any font. Override the detection at any
time:

```bash
tmux set -g @nerd_font on    # or off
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

- `Prefix r`: reload config
- `Prefix f`: fuzzy session picker
- `Prefix R`: save a compressed recovery snapshot
- `Prefix Ctrl-r`: restore latest recovery snapshot
- `Prefix W`: run tmux doctor
- `Prefix A`: create or attach the AI workspace
- `Prefix M`: create or attach the monitor workspace
- `Prefix t`: popup scratch tmux session
- `Prefix T`: popup system monitor
- `Prefix g`: popup git UI or git log
- `F12`: nested tmux protection toggle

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
scripts/                   recovery, audit, workspace, status helpers
sessions/                  legacy workspace templates
systemd/user/              user service and timer units
shell/                     optional shell integration
rollback.sh                restore latest installer backup
```

## GitHub Safety

Do not store personal access tokens in this repository, tmux config, shell
startup files, or git remotes. Use `gh auth login` or a credential manager.
