# VPS tmux Audit - 2026-05-12

## Scope Completed As dev

The audit and remediation were performed as user `dev` on Ubuntu 24.04.4 with
tmux 3.4. The account does not have passwordless sudo, so root-owned files,
root tmux sockets, `/etc/systemd/system`, and `/home/claw` were inspected only
where normal permissions allowed.

## Findings

- Active dev tmux server used socket `/tmp/tmux-1000/default`.
- Active dev session was `god` with one bash pane in `/home/dev`.
- Root and dev both had `tmux a -t god` attach processes visible.
- `/tmp/tmux-0` and `/tmp/tmux-1001` existed but were not readable as dev.
- System units existed: `tmux-god@.service`, `tmux-persist-save.service`, and
  `tmux-persist-save.timer`.
- The dev tmux global environment had leaked root launch context:
  `PWD=/root`, `XDG_RUNTIME_DIR=/run/user/0`, and root DBus path.
- The previous config was one large file with high-overhead status polling.
- `tmux-resurrect` had pane-content capture enabled, which can store secrets.
- Resurrect state existed but was minimal and not compressed/rotated.
- Most plugin remotes used `https://git::@github.com/...` URLs.
- The user systemd bus was unavailable in the current session, preventing
  `systemctl --user enable --now`.

## Remediation

- Installed modular tmux config under `~/.config/tmux/conf.d`.
- Sanitized tmux global environment and corrected `PWD=/home/dev`.
- Disabled pane-content capture and terminal passthrough by default.
- Reduced status polling to 10 seconds with one combined status helper.
- Added compressed snapshot rotation under `~/.local/state/tmux-ultimate`.
- Added doctor, watchdog, stale socket cleanup, plugin audit, and restore
  helpers.
- Added user systemd service/timer units for per-user persistence.
- Normalized plugin remotes to plain GitHub HTTPS.
- Added AI and monitor workspace helpers.
- Added rollback and installation backups.

## Remaining Administrative Work

These require root or a real dev login with a working user systemd bus:

- Decide whether to disable or replace root-owned `tmux-god@root.service`.
- Decide whether to disable the system-wide `tmux-persist-save.timer` after
  user timers are enabled.
- Enable lingering for dev if reboot persistence must work without login:
  `sudo loginctl enable-linger dev`.
- Re-run `systemctl --user enable --now tmux-ultimate.service
  tmux-ultimate-snapshot.timer` from a direct dev login.
