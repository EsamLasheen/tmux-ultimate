# Migration Notes

## From v4 Monolithic Config

The old single `tmux.conf` has been split into modules under `conf.d/`.
Existing plugins and session scripts are preserved, but the active plugin list
is smaller to reduce VPS overhead.

Major behavior changes:

- status interval changed from 2 seconds to 10 seconds
- pane-content resurrection changed from on to off
- terminal passthrough changed from on to off
- user systemd units are preferred over root-owned tmux automation
- logs and snapshots moved from ad hoc home files to `~/.local/state`

## User-Specific Overrides

Move custom edits to:

```text
~/.config/tmux/local.tmux
```

This keeps upgrades clean and avoids merge conflicts.

## Root and Other Users

This repo is portable, but install it separately per user. Do not share tmux
sockets across users. Root tmux sessions should be temporary and task-specific.
