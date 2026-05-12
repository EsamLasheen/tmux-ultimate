# Recovery Guide

## Snapshot Locations

- raw resurrect files: `~/.tmux/resurrect`
- compressed snapshots: `~/.local/state/tmux-ultimate/snapshots`
- logs: `~/.local/state/tmux-ultimate/logs`

## Manual Save

```bash
~/.tmux/scripts/tmux-snapshot.sh
```

Inside tmux: `Prefix R`.

## Manual Restore

```bash
~/.tmux/scripts/tmux-restore-latest.sh
```

Inside tmux: `Prefix Ctrl-r`.

## Bootstrap After Login

```bash
~/.tmux/scripts/tmux-bootstrap.sh god
tmux attach -t god
```

## Roll Back Config

```bash
./rollback.sh
```

The rollback script restores files from the latest `~/.tmux/backups/install-*`
directory and reloads tmux if possible.

## Known Limits

tmux-resurrect can restore session/window/pane layout and selected commands. It
cannot safely reconstruct arbitrary in-memory process state. Long-running agents
should write their own logs and checkpoints outside tmux.
