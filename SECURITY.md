# Security Notes

## Secrets

Never place tokens, API keys, passwords, or private keys in:

- tmux config
- tmux status scripts
- shell startup files
- git remotes
- resurrect snapshots
- pane logs

The sanitizer removes token-like variables from tmux global environment, but it
cannot remove secrets already printed into running panes or external logs.

## Root Usage

Prefer per-user tmux. Avoid root-owned persistent tmux automation unless there
is a specific operational requirement. Root sessions increase blast radius and
can leak privileged environment into restored panes.

## Plugins

Plugins are git repositories executed by tmux. Keep the list short, audit
remotes, and avoid untrusted forks.

```bash
~/.tmux/scripts/tmux-plugin-audit.sh
```
