#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════════════╗
# ║       TMUX ULTIMATE — Automated Installer                     ║
# ╚══════════════════════════════════════════════════════════════════╝

set -euo pipefail

CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
RED='\033[0;31m'
DIM='\033[2m'
BOLD='\033[1m'
NC='\033[0m'

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TMUX_DIR="$HOME/.tmux"

info()    { echo -e "${CYAN}[*]${NC} $1"; }
success() { echo -e "${GREEN}[+]${NC} $1"; }
warn()    { echo -e "${YELLOW}[!]${NC} $1"; }
error()   { echo -e "${RED}[-]${NC} $1"; }

echo ""
echo -e "${MAGENTA}${BOLD}"
cat << 'LOGO'
  ╔╦╗╔╦╗╦ ╦═╗ ╦
   ║ ║║║║ ║╔╩╦╝
   ╩ ╩ ╩╚═╝╩ ╚═  ULTIMATE v4.0
LOGO
echo -e "${NC}"
echo -e "${DIM}  Thermonuclear Edition Installer${NC}"
echo ""

# ── Check tmux ──────────────────────────────────────────────────
if ! command -v tmux &>/dev/null; then
  error "tmux is not installed!"
  echo ""
  info "Install tmux first:"
  echo "  Ubuntu/Debian:  sudo apt install tmux"
  echo "  Fedora/RHEL:    sudo dnf install tmux"
  echo "  macOS:          brew install tmux"
  echo "  Arch:           sudo pacman -S tmux"
  exit 1
fi

TMUX_VER=$(tmux -V | grep -oE '[0-9]+\.[0-9]+')
info "Found tmux version: ${TMUX_VER}"

# ── Check dependencies ──────────────────────────────────────────
info "Checking optional dependencies..."

deps=("fzf" "git" "bc" "curl" "htop" "tree")
missing=()

for dep in "${deps[@]}"; do
  if command -v "$dep" &>/dev/null; then
    echo -e "  ${GREEN}+${NC} $dep"
  else
    echo -e "  ${YELLOW}-${NC} $dep ${DIM}(optional)${NC}"
    missing+=("$dep")
  fi
done

# Nice-to-haves
for dep in "lazygit" "mc" "ranger" "node" "python3" "kubectl" "docker"; do
  if command -v "$dep" &>/dev/null; then
    echo -e "  ${GREEN}+${NC} $dep"
  fi
done

if [ ${#missing[@]} -gt 0 ]; then
  echo ""
  warn "Missing optional deps: ${missing[*]}"
  warn "Some features will be limited. Install them for full experience."
fi
echo ""

# ── Backup existing config ──────────────────────────────────────
if [ -f "$HOME/.tmux.conf" ]; then
  backup="$HOME/.tmux.conf.backup.$(date +%Y%m%d_%H%M%S)"
  warn "Backing up existing .tmux.conf -> $backup"
  cp "$HOME/.tmux.conf" "$backup"
fi

if [ -d "$TMUX_DIR/scripts" ]; then
  backup_dir="$TMUX_DIR/scripts.backup.$(date +%Y%m%d_%H%M%S)"
  warn "Backing up existing scripts -> $backup_dir"
  cp -r "$TMUX_DIR/scripts" "$backup_dir"
fi

# ── Install config ──────────────────────────────────────────────
info "Installing tmux.conf..."
cp "$REPO_DIR/tmux.conf" "$HOME/.tmux.conf"
success "tmux.conf installed"

# ── Install scripts ─────────────────────────────────────────────
info "Installing scripts..."
mkdir -p "$TMUX_DIR/scripts"
cp "$REPO_DIR/scripts/"*.sh "$TMUX_DIR/scripts/"
chmod +x "$TMUX_DIR/scripts/"*.sh
success "Scripts installed to $TMUX_DIR/scripts/"

# ── Install session templates ───────────────────────────────────
info "Installing session templates..."
mkdir -p "$TMUX_DIR/sessions"
cp "$REPO_DIR/sessions/"*.sh "$TMUX_DIR/sessions/"
chmod +x "$TMUX_DIR/sessions/"*.sh
success "Session templates installed to $TMUX_DIR/sessions/"

# ── Create log directory ────────────────────────────────────────
mkdir -p "$HOME/tmux-logs"
success "Log directory created at ~/tmux-logs"

# ── Install TPM (tmux plugin manager) ──────────────────────────
if [ ! -d "$TMUX_DIR/plugins/tpm" ]; then
  info "Installing TPM (Tmux Plugin Manager)..."
  git clone https://github.com/tmux-plugins/tpm "$TMUX_DIR/plugins/tpm" 2>/dev/null
  success "TPM installed"
else
  success "TPM already installed"
fi

# ── Install plugins ─────────────────────────────────────────────
info "Installing tmux plugins via TPM..."
if [ -f "$TMUX_DIR/plugins/tpm/bin/install_plugins" ]; then
  "$TMUX_DIR/plugins/tpm/bin/install_plugins" 2>/dev/null || true
  success "Plugins installed"
else
  warn "TPM install script not found. Start tmux and press Prefix+I to install plugins."
fi

# ── Done ────────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}${BOLD}Installation complete!${NC}"
echo ""
echo -e "  ${CYAN}Next steps:${NC}"
echo "  1. Start tmux:             tmux"
echo "  2. Install plugins:        Prefix (Ctrl+a) + I"
echo "  3. Reload config:          Prefix (Ctrl+a) + r"
echo ""
echo -e "  ${CYAN}Quick reference:${NC}"
echo "  Prefix:                    Ctrl+a"
echo "  Split horizontal:          Prefix + |"
echo "  Split vertical:            Prefix + -"
echo "  Navigate panes:            Alt + h/j/k/l"
echo "  Switch windows:            Alt + 1-9"
echo "  Popup terminal:            Prefix + t"
echo "  Popup git:                 Prefix + g"
echo "  Session wizard:            Prefix + f"
echo "  Context menu:              Prefix + ;"
echo "  File sidebar:              Prefix + Tab"
echo ""
echo -e "  ${DIM}See README.md for the full keybinding reference.${NC}"
echo ""
