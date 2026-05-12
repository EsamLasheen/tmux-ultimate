# Architecture

## Runtime Layers

1. `~/.tmux.conf` is a small entrypoint.
2. `~/.config/tmux/conf.d/*.tmux` defines core options, security, keys,
   status, popups, recovery, AI workflows, and plugins.
3. `~/.tmux/scripts/*.sh` contains all operational logic.
4. `~/.local/state/tmux-ultimate` stores logs and snapshots.
5. `~/.config/systemd/user` contains optional user service/timer units.

## Design Choices

- tmux config stays declarative; stateful behavior lives in scripts.
- recovery is user-scoped, not root-scoped.
- plugin list is reduced to reliable essentials.
- pane contents are not captured by default because terminal scrollback often
  contains secrets, prompts, and one-time credentials.
- status rendering uses one combined helper to avoid frequent process fan-out.

## Sessions

- `god`: persistent fallback shell session.
- `ai`: on-demand AI/agent workspace.
- `monitor`: on-demand monitoring workspace.
- `scratch`: popup scratch session.

## Persistence Flow

`tmux-ultimate-snapshot.timer` runs `tmux-watchdog.sh`, which:

- removes stale owned sockets
- ensures a fallback session exists
- sanitizes the tmux global environment
- saves a tmux-resurrect state
- compresses and rotates the snapshot
