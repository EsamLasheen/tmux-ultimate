# Changelog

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
