#!/usr/bin/env bash
# Install a user-local fzf binary so the fuzzy pickers work everywhere.
# Safe to re-run. Installs to ~/.tmux/bin (and links into ~/.local/bin).
set -euo pipefail

dest_dir="$HOME/.tmux/bin"
mkdir -p "$dest_dir" "$HOME/.local/bin"

arch="$(uname -m)"
case "$arch" in
  x86_64|amd64) fzf_arch="amd64" ;;
  aarch64|arm64) fzf_arch="arm64" ;;
  *) echo "unsupported arch: $arch" >&2; exit 1 ;;
esac

if [ -x "$dest_dir/fzf" ]; then
  echo "fzf already present: $($dest_dir/fzf --version)"
  exit 0
fi

echo "querying latest fzf release..."
tag="$(curl -fsSL https://api.github.com/repos/junegunn/fzf/releases/latest \
        | sed -n 's/.*"tag_name": *"\([^"]*\)".*/\1/p' | head -n1)"
[ -n "$tag" ] || { echo "could not determine latest fzf release" >&2; exit 1; }
ver="${tag#v}"

url="https://github.com/junegunn/fzf/releases/download/${tag}/fzf-${ver}-linux_${fzf_arch}.tar.gz"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
echo "downloading $url"
curl -fsSL "$url" -o "$tmp/fzf.tar.gz"
tar -xzf "$tmp/fzf.tar.gz" -C "$tmp"
install -m 0755 "$tmp/fzf" "$dest_dir/fzf"
ln -sf "$dest_dir/fzf" "$HOME/.local/bin/fzf" 2>/dev/null || true
echo "installed: $($dest_dir/fzf --version)"
