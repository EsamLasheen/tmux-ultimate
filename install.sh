#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ts="$(date -u +%Y%m%dT%H%M%SZ)"
backup_dir="$HOME/.tmux/backups/install-$ts"

need() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "missing required command: $1" >&2
    exit 1
  }
}

need tmux
need git
need tar

umask 077
mkdir -p "$backup_dir" "$HOME/.tmux" "$HOME/.config/tmux/conf.d" "$HOME/.config/systemd/user" "$HOME/.local/state/tmux-ultimate/logs" "$HOME/.local/state/tmux-ultimate/snapshots"
chmod 700 "$HOME/.tmux" "$HOME/.tmux/backups" "$backup_dir" 2>/dev/null || true

for path in "$HOME/.tmux.conf" "$HOME/.config/tmux" "$HOME/.bashrc"; do
  if [ -e "$path" ]; then
    tar -C "$HOME" -czf "$backup_dir/$(basename "$path").tar.gz" "${path#$HOME/}"
  fi
done

install -m 0644 "$repo_dir/tmux.conf" "$HOME/.tmux.conf"
find "$repo_dir/conf.d" -maxdepth 1 -type f -name '*.tmux' -print0 |
  while IFS= read -r -d '' file; do
    install -m 0644 "$file" "$HOME/.config/tmux/conf.d/$(basename "$file")"
  done

mkdir -p "$HOME/.tmux/scripts" "$HOME/.tmux/sessions" "$HOME/.tmux/themes" "$HOME/.tmux/bin"
find "$repo_dir/scripts" -maxdepth 1 -type f -name '*.sh' -print0 |
  while IFS= read -r -d '' file; do
    install -m 0755 "$file" "$HOME/.tmux/scripts/$(basename "$file")"
  done

if [ -d "$repo_dir/themes" ]; then
  find "$repo_dir/themes" -maxdepth 1 -type f -name '*.theme' -print0 |
    while IFS= read -r -d '' file; do
      install -m 0644 "$file" "$HOME/.tmux/themes/$(basename "$file")"
    done
fi

if [ -d "$repo_dir/sessions" ]; then
  find "$repo_dir/sessions" -maxdepth 1 -type f -name '*.sh' -print0 |
    while IFS= read -r -d '' file; do
      install -m 0755 "$file" "$HOME/.tmux/sessions/$(basename "$file")"
    done
fi

if [ -d "$repo_dir/systemd/user" ]; then
  find "$repo_dir/systemd/user" -maxdepth 1 -type f -print0 |
    while IFS= read -r -d '' file; do
      install -m 0644 "$file" "$HOME/.config/systemd/user/$(basename "$file")"
    done
fi

mkdir -p "$HOME/.bashrc.d"
install -m 0644 "$repo_dir/shell/tmux-ultimate.bash" "$HOME/.bashrc.d/tmux-ultimate.bash"
if ! grep -q 'tmux-ultimate.bash' "$HOME/.bashrc" 2>/dev/null; then
  printf '\n# tmux-ultimate shell integration\n[ -r "$HOME/.bashrc.d/tmux-ultimate.bash" ] && . "$HOME/.bashrc.d/tmux-ultimate.bash"\n' >> "$HOME/.bashrc"
fi

chmod 700 "$HOME/.tmux" "$HOME/.tmux/resurrect" "$HOME/.local/state/tmux-ultimate" "$HOME/.local/state/tmux-ultimate/logs" "$HOME/.local/state/tmux-ultimate/snapshots" 2>/dev/null || true
find "$HOME/.tmux/backups" -type d -exec chmod 700 {} + 2>/dev/null || true
find "$HOME/.tmux/backups" -type f -exec chmod 600 {} + 2>/dev/null || true

"$HOME/.tmux/scripts/tmux-normalize-plugin-remotes.sh" 2>/dev/null || true
if [ ! -x "$HOME/.tmux/plugins/tpm/tpm" ]; then
  "$HOME/.tmux/scripts/tmux-plugin-bootstrap.sh"
fi

# Best-effort: provide a user-local fzf for the fuzzy pickers.
if ! command -v fzf >/dev/null 2>&1 && [ ! -x "$HOME/.tmux/bin/fzf" ]; then
  "$HOME/.tmux/scripts/tmux-get-fzf.sh" 2>/dev/null ||
    echo "note: fzf bootstrap skipped (offline?); pickers will prompt to install" >&2
fi

# Validate first, then apply the configuration to the live server. TPM's
# command-line installer reads plugin options and its path from that server.
# start-server guarantees this works on a fresh machine with no tmux running.
tmux start-server 2>/dev/null || true
tmux source-file -n "$HOME/.tmux.conf"
tmux source-file "$HOME/.tmux.conf"
"$HOME/.tmux/scripts/tmux-bootstrap.sh" god

if systemctl --user status >/dev/null 2>&1; then
  systemctl --user daemon-reload
  systemctl --user enable --now tmux-ultimate.service tmux-ultimate-snapshot.timer
else
  echo "user systemd bus is unavailable; units were installed but not enabled" >&2
fi

echo "installed tmux-ultimate"
echo "backup directory: $backup_dir"
