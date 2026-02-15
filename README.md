# TMUX ULTIMATE v4.0 — Thermonuclear Edition

A feature-packed, opinionated tmux configuration with a **Neon Fusion** color theme, dual status bars, 17+ plugins, productivity scripts, and workspace templates. Designed for developers, sysadmins, and power users who live in the terminal.

```
  ╔╦╗╔╦╗╦ ╦═╗ ╦
   ║ ║║║║ ║╔╩╦╝
   ╩ ╩ ╩╚═╝╩ ╚═  ULTIMATE v4.0
```

---

## Features at a Glance

- **Neon Fusion theme** with dual status bars (system info + session/windows)
- **17 plugins** via TPM for session saving, fuzzy finding, clipboard, and more
- **Smart pane navigation** with vim-tmux seamless integration
- **Popup windows** for lazygit, htop, file managers, calculator, process killer
- **Context menus** with right-click support
- **Workspace templates** for web dev, Python, DevOps, sysadmin
- **Pomodoro timer** built into the status bar
- **System monitoring** — CPU, RAM, disk, load, network speed, battery
- **Git status**, Docker containers, Kubernetes context in status bar
- **Session persistence** — auto-save & restore across reboots
- **SSH/root detection** — status bar changes color when remote or root
- **Nested tmux support** — F12 to toggle inner/outer
- **Pane logging** — capture terminal output to files
- **File sidebar** — tree view with Prefix+Tab

---

## Screenshots

> *Your terminal will look like the cockpit of a spaceship.*

**Dual status bar layout:**
```
┌─────────────────────────────────────────────────────────────┐
│ NEON | main ●↑2 | 18.2 | 󰡨 3/5 |  25:00       ... system │  ← Row 2 (info)
├─────────────────────────────────────────────────────────────┤
│                                                             │
│                    Your terminal here                       │
│                                                             │
├─────────────────────────────────────────────────────────────┤
│  SESSION   1 editor  2 server  3 git    root  host 14:30  │  ← Row 1 (tabs)
└─────────────────────────────────────────────────────────────┘
```

---

## Requirements

| Dependency | Required | Purpose |
|------------|----------|---------|
| **tmux** >= 3.2 | Yes | The terminal multiplexer itself |
| **git** | Yes | Plugin manager (TPM) |
| **bash** >= 4.0 | Yes | Scripts |
| **fzf** | Recommended | Fuzzy finder for sessions, files, URLs |
| **curl** | Recommended | Weather widget |
| **bc** | Optional | Calculator popup |
| **htop** | Optional | Process viewer popup |
| **tree** | Optional | Sidebar file tree |
| **lazygit** | Optional | Git popup UI |
| **mc** or **ranger** | Optional | File manager popup |
| **node** | Optional | Node.js version display |
| **python3** | Optional | Python env display |
| **docker** | Optional | Container count widget |
| **kubectl** | Optional | Kubernetes context widget |

---

## Installation

### Quick Install

```bash
git clone https://github.com/YOUR_USERNAME/tmux-ultimate.git
cd tmux-ultimate
bash install.sh
```

### Manual Install

```bash
# 1. Copy the config
cp tmux.conf ~/.tmux.conf

# 2. Copy scripts
mkdir -p ~/.tmux/scripts ~/.tmux/sessions
cp scripts/*.sh ~/.tmux/scripts/
cp sessions/*.sh ~/.tmux/sessions/
chmod +x ~/.tmux/scripts/*.sh ~/.tmux/sessions/*.sh

# 3. Install TPM (plugin manager)
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

# 4. Start tmux and install plugins
tmux
# Press Prefix (Ctrl+a) + I to install all plugins
```

### Uninstall

```bash
bash uninstall.sh
```

---

## Keybinding Reference

> **Prefix** = `Ctrl+a` (changed from default `Ctrl+b`)

### Basics

| Key | Action |
|-----|--------|
| `Prefix + r` | Reload config |
| `Prefix + a` | Toggle last window |
| `Prefix + ;` | Open context menu |
| `F12` | Toggle nested tmux (inner/outer) |

### Windows

| Key | Action |
|-----|--------|
| `Prefix + c` | New window (in current path) |
| `Prefix + C` | New window (home directory) |
| `Prefix + n` | Next window |
| `Prefix + p` | Previous window |
| `Alt + 1-9` | Jump to window 1-9 (no prefix!) |
| `Ctrl+Shift + Left/Right` | Move window left/right |

### Pane Splitting

| Key | Action |
|-----|--------|
| `Prefix + \|` | Split horizontally |
| `Prefix + -` | Split vertically |
| `Prefix + \|` (shift) | Full-width horizontal split |
| `Prefix + _` | Full-height vertical split |

### Pane Navigation

| Key | Action |
|-----|--------|
| `Alt + h/j/k/l` | Move between panes (no prefix, vim-aware) |
| `Alt + Arrow keys` | Move between panes (no prefix) |
| `Prefix + h/j/k/l` | Move between panes |

### Pane Resizing

| Key | Action |
|-----|--------|
| `Prefix + H/J/K/L` | Resize pane by 5 cells |
| `Prefix + Ctrl+h/j/k/l` | Resize pane by 1 cell |

### Pane Operations

| Key | Action |
|-----|--------|
| `Prefix + z` | Toggle zoom (fullscreen pane) |
| `Prefix + x` | Kill pane |
| `Prefix + X` | Kill window |
| `Prefix + Q` | Kill session (with confirmation) |
| `Prefix + >` / `<` | Swap pane down/up |
| `Prefix + Space` | Cycle layouts |
| `Prefix + m` | Mark pane |
| `Prefix + M` | Swap with marked pane |
| `Prefix + !` | Break pane to new window |
| `Prefix + @` | Join pane from another window |
| `Prefix + S` | Toggle synchronized panes |
| `Prefix + Ctrl+o` | Rotate panes |

### Layouts

| Key | Action |
|-----|--------|
| `Prefix + I` | IDE layout (editor + 2 terminals) |
| `Prefix + E` | 3-column even layout |
| `Prefix + G` | Tiled grid layout |
| `Prefix + V` | Main-vertical layout |
| `Prefix + B` | Main-horizontal layout |
| `Prefix + 4` | 4-pane quadrant layout |

### Sessions

| Key | Action |
|-----|--------|
| `Prefix + N` | New session (with name prompt) |
| `Prefix + s` | Session tree picker |
| `Prefix + w` | Window tree picker |
| `Prefix + f` | FZF session wizard (pick or create) |
| `Prefix + (` / `)` | Previous/next session |
| `Prefix + F1` | Workspace templates menu |

### Popups & Floating Windows

| Key | Action |
|-----|--------|
| `Prefix + t` | Popup scratch terminal |
| `Prefix + T` | Popup htop/top |
| `Prefix + g` | Popup lazygit |
| `Prefix + e` | Popup file manager (mc/ranger) |
| `Prefix + =` | Popup quick notes (~/notes.md) |
| `Prefix + ?` | Popup man page lookup |
| `Prefix + Ctrl+f` | Popup file finder (fzf) |
| `Prefix + Ctrl+k` | Popup process killer |
| `Prefix + Ctrl+e` | Popup calculator |

### Copy Mode (Vi-style)

| Key | Action |
|-----|--------|
| `Prefix + Enter` or `v` | Enter copy mode |
| `v` | Begin selection |
| `Ctrl+v` | Rectangle selection |
| `y` | Yank (copy) selection |
| `Escape` | Cancel |
| `H` / `L` | Start/end of line |
| `/` | Search forward |
| `Prefix + P` | Paste buffer |
| `Prefix + b` | Choose buffer |
| Double-click | Select word |
| Triple-click | Select line |

### Pomodoro Timer

| Key | Action |
|-----|--------|
| `Prefix + F5` | Start 25-min work session |
| `Prefix + F6` | Start 5-min break |
| `Prefix + F7` | Stop timer |

### Utility

| Key | Action |
|-----|--------|
| `Prefix + Ctrl+s` | Save pane history to file |
| `Prefix + Ctrl+x` | Clear pane + scrollback history |
| Right-click on pane | Pane context menu |

---

## Plugins

All plugins are managed via [TPM](https://github.com/tmux-plugins/tpm). Press `Prefix + I` to install, `Prefix + U` to update.

| Plugin | Key | Description |
|--------|-----|-------------|
| **tpm** | — | Tmux Plugin Manager |
| **tmux-resurrect** | `Prefix + Ctrl+s` (save) / `Prefix + Ctrl+r` (restore) | Save and restore sessions across reboots |
| **tmux-continuum** | — | Auto-saves sessions every 15 min, auto-restores on start |
| **tmux-fingers** | `Prefix + F` | Vimium-style hint overlay to copy text (IPs, hashes, URLs, emails) |
| **tmux-jump** | `Prefix + J` | EasyMotion — type a char, jump to labeled match |
| **tmux-fzf** | `Prefix + F3` | FZF-powered fuzzy finder for sessions, windows, panes, commands |
| **tmux-copycat** | `Prefix + /` | Regex search in copy mode for URLs, IPs, file paths |
| **tmux-yank** | — | System clipboard integration (copy from tmux to OS clipboard) |
| **tmux-open** | `o` (in copy mode) | Open highlighted URL/file; `Ctrl+o` opens in editor; `S` googles it |
| **extrakto** | `Prefix + Tab` | FZF text extractor — scan pane for tokens, pick, copy or insert |
| **tmux-fzf-url** | `Prefix + u` | Scan pane for URLs, pick with FZF, open in browser |
| **tmux-sessionist** | `Prefix + g` / `S` / `C` | Enhanced session management |
| **tmux-cowboy** | `Prefix + x x` | Force-kill hung processes (sends SIGKILL) |
| **tmux-logging** | `Prefix + Shift+P` | Toggle pane logging to file; `Alt+p` for screenshot |
| **tmux-sidebar** | `Prefix + Tab` | File tree sidebar (uses `tree` command) |
| **tmux-pain-control** | — | Pane switching helpers |
| **vim-tmux-navigator** | `Ctrl+h/j/k/l` | Seamless navigation between vim and tmux panes |

---

## Status Bar Scripts

All scripts live in `~/.tmux/scripts/` and are called by the status bar every 2 seconds.

| Script | Info Displayed | Cache |
|--------|---------------|-------|
| `git_status.sh` | Branch name, dirty indicator, ahead/behind count | No |
| `cpu.sh` | CPU usage % with color-coded bar graph | No |
| `ram.sh` | RAM used/total with color-coded bar graph | No |
| `disk.sh` | Disk usage for `/` with bar graph | No |
| `load_avg.sh` | System load averages (1/5/15 min) | No |
| `battery.sh` | Battery level with icon (or plug icon for desktops) | No |
| `weather.sh` | Current weather from wttr.in | 30 min |
| `online.sh` | Network connectivity indicator | 30 sec |
| `network_speed.sh` | RX/TX transfer rates | 2 sec |
| `docker.sh` | Running/total Docker container count | 10 sec |
| `k8s.sh` | Kubernetes context and namespace | 5 sec |
| `pomodoro.sh` | Active Pomodoro timer countdown | No |
| `todo.sh` | Pending/total count from ~/todo.md | No |
| `node_version.sh` | Node.js version (only in Node projects) | No |
| `python_env.sh` | Python version + venv name | No |
| `ssh_host.sh` | Remote IP when connected via SSH | No |
| `uptime.sh` | System uptime | No |
| `startup.sh` | Dashboard shown on tmux start | N/A |
| `session_menu.sh` | Workspace template launcher | N/A |

---

## Session Templates

Launch preset workspaces from the menu (`Prefix + F1`) or directly:

```bash
bash ~/.tmux/sessions/webdev.sh ~/my-project
bash ~/.tmux/sessions/python.sh ~/my-app
bash ~/.tmux/sessions/devops.sh
bash ~/.tmux/sessions/sysadmin.sh
```

| Template | Windows Created |
|----------|----------------|
| **webdev** | editor, server, git, test, shell |
| **python** | editor, repl, test, debug, shell |
| **devops** | docker, k8s, logs, monitor, shell |
| **sysadmin** | monitor (htop), logs, network, disk, shell |

---

## Theme: Neon Fusion

The color palette is inspired by cyberpunk aesthetics:

| Color | Hex | Usage |
|-------|-----|-------|
| Background dark | `#0a0e14` | Info bar background |
| Background bar | `#1a1e2e` | Main status bar |
| Background elem | `#282e44` | Inactive window tabs |
| Cyan | `#00e5ff` | Active pane border, active tab |
| Magenta | `#ff00ff` | Session name, messages |
| Yellow | `#ffe700` | Prefix indicator, warnings |
| Green | `#00ff9f` | Healthy status indicators |
| Pink | `#ff5ecf` | Branding, pane menus |
| Orange | `#ff9e64` | SSH indicator, moderate warnings |
| Red | `#ff5555` | Root user, high usage, errors |
| Blue | `#7aa2f7` | Host name, user info |
| White | `#c0caf5` | Default text |
| Dim | `#565f89` | Inactive/muted elements |

### Conditional Theming

- **Root user**: Status bar turns red with `ROOT:` prefix
- **SSH session**: Status bar turns orange with remote icon
- **Nested tmux**: Press F12 to dim outer tmux and pass keys to inner

---

## Customization

### Adding a new status bar script

1. Create `~/.tmux/scripts/my_script.sh`:
   ```bash
   #!/usr/bin/env bash
   echo "#[fg=#00e5ff]My Info"
   ```
2. Make it executable: `chmod +x ~/.tmux/scripts/my_script.sh`
3. Add it to the status bar in `~/.tmux.conf`:
   ```
   #(~/.tmux/scripts/my_script.sh)
   ```

### Adding a new session template

1. Create `~/.tmux/sessions/my_template.sh`
2. Add it to the F1 menu in `~/.tmux.conf`

### Changing the prefix key

Edit this section in `~/.tmux.conf`:
```
unbind C-b
set -g prefix C-a     # Change C-a to your preferred key
bind C-a send-prefix
```

### Disabling the second status bar

```
set -g status 1       # Change from 2 to 1
```

---

## File Structure

```
tmux-ultimate/
├── tmux.conf          # Main tmux configuration
├── install.sh         # Automated installer
├── uninstall.sh       # Uninstaller (restores backups)
├── README.md          # This file
├── .gitignore
├── scripts/           # Status bar & utility scripts
│   ├── battery.sh     # Battery level indicator
│   ├── cpu.sh         # CPU usage bar
│   ├── ram.sh         # RAM usage bar
│   ├── disk.sh        # Disk usage bar
│   ├── load_avg.sh    # System load averages
│   ├── online.sh      # Network connectivity check
│   ├── network_speed.sh # RX/TX bandwidth
│   ├── weather.sh     # Current weather (wttr.in)
│   ├── git_status.sh  # Git branch & status
│   ├── docker.sh      # Docker container count
│   ├── k8s.sh         # Kubernetes context
│   ├── pomodoro.sh    # Pomodoro timer
│   ├── todo.sh        # TODO counter (~/todo.md)
│   ├── node_version.sh # Node.js version
│   ├── python_env.sh  # Python env info
│   ├── ssh_host.sh    # SSH remote IP
│   ├── uptime.sh      # System uptime
│   ├── startup.sh     # Startup dashboard
│   └── session_menu.sh # Workspace template launcher
├── sessions/          # Workspace templates
│   ├── webdev.sh      # Web development workspace
│   ├── python.sh      # Python development workspace
│   ├── devops.sh      # DevOps workspace
│   └── sysadmin.sh    # System administration workspace
└── themes/            # (future) Additional color themes
```

---

## Tips & Tricks

- **Quick session switching**: `Prefix + f` opens an FZF session picker. Type a name that doesn't exist to create a new session.
- **Copy anything**: `Prefix + F` shows hints on every selectable text (URLs, IPs, git hashes, emails). Just type the hint characters.
- **Extract text from output**: `Prefix + Tab` scans the visible pane for tokens and lets you fuzzy-pick one to copy or insert.
- **Log your terminal**: Right-click a pane and select "Log Toggle" to save all output to a file.
- **Run same command everywhere**: `Prefix + S` syncs all panes — everything you type goes to all panes at once.
- **Rescue a stuck process**: `Prefix + x` twice (via tmux-cowboy) sends SIGKILL to a hung process.
- **Navigate vim+tmux seamlessly**: If you use vim/neovim with `vim-tmux-navigator`, `Alt+h/j/k/l` moves between both vim splits and tmux panes.

---

## Troubleshooting

**Plugins not loading:**
```bash
# Reinstall TPM
rm -rf ~/.tmux/plugins/tpm
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
# Then press Prefix + I inside tmux
```

**Icons not showing:**
Install a [Nerd Font](https://www.nerdfonts.com/) and configure your terminal to use it.

**Colors look wrong:**
Make sure your terminal supports true color. Test with:
```bash
printf "\x1b[38;2;255;100;0mTrue Color Test\x1b[0m\n"
```

**Status bar scripts not working:**
```bash
chmod +x ~/.tmux/scripts/*.sh
```

**Weather not showing:**
Requires `curl` and internet access. The script caches results for 30 minutes.

---

## License

MIT License — do whatever you want with it.

---

> Built with obsessive attention to detail. If you find this useful, drop a star.
