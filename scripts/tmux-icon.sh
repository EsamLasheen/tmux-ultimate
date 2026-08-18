#!/usr/bin/env bash
# Icon mapper for the tmux-ultimate status line.
#
# Usage:
#   tmux-icon.sh <symbol> [on|off]
#
# <symbol> is either a pane command name (nvim, bash, git, ...) or a dotted
# status symbol (.session .prefix .sync .zoom .cpu .mem .disk .load .clock
# .user .host .branch .net .bell .search .folder .doc .up .down .terminal).
#
# Second argument switches between Nerd Font glyphs ("on") and a plain
# geometric fallback ("off", or anything else) that renders in every font.
# Codepoints verified against the official nerd-fonts-generated.css.
set -euo pipefail

symbol="${1:-}"
case "${2:-}" in
  on|1|true) nerd=1 ;;
  *) nerd=0 ;;
esac

if [ "$nerd" -eq 1 ]; then
  case "$symbol" in
    .session)  printf '\uf2d0' ;;   # fa-window_maximize
    .prefix)   printf '\uf084' ;;   # fa-key
    .sync)     printf '\uf021' ;;   # fa-refresh
    .zoom)     printf '\uf065' ;;   # fa-expand
    .cpu)      printf '\uf2db' ;;   # fa-microchip
    .mem)      printf '\uefc5' ;;   # fa-memory
    .disk)     printf '\uf0a0' ;;   # fa-hdd-o
    .load)     printf '\uf012' ;;   # fa-signal
    .clock)    printf '\uf017' ;;   # fa-clock-o
    .user)     printf '\uf007' ;;   # fa-user
    .host)     printf '\uf109' ;;   # fa-laptop
    .branch)   printf '\uf126' ;;   # fa-code-branch
    .net)      printf '\uf1eb' ;;   # fa-wifi
    .bell)     printf '\uf0f3' ;;   # fa-bell
    .search)   printf '\uf002' ;;   # fa-search
    .folder)   printf '\uf07b' ;;   # fa-folder
    .doc)      printf '\uf15b' ;;   # fa-file
    .alert)    printf '\uf071' ;;   # fa-exclamation-triangle
    .up)       printf '\uf062' ;;   # fa-arrow-up
    .down)     printf '\uf063' ;;   # fa-arrow-down
    .terminal) printf '\uf120' ;;   # fa-terminal
    nvim)      printf '\ue6ae' ;;   # custom-neovim
    vim|vi)    printf '\ue62b' ;;   # custom-vim
    bash|sh|zsh|fish|ksh|dash)  printf '\ue760' ;;  # dev-bash
    python|python3|ipython|pip)  printf '\ue73c' ;;  # dev-python
    node|npm|npx|yarn|pnpm|bun|deno)  printf '\ue718' ;;  # dev-nodejs
    git|lazygit|gitui|tig)      printf '\ue702' ;;  # dev-git
    docker|docker-compose)      printf '\uf21f' ;;  # fa-docker
    kubectl|k9s|helm|minikube)  printf '\ue81d' ;;  # dev-kubernetes
    ssh|mosh|scp|sftp)          printf '\uf084' ;;  # fa-key
    man|man-db)                 printf '\uf02d' ;;  # fa-book
    htop|btop|top|glances|vtop) printf '\uf0e4' ;;  # fa-tachometer
    ranger|mc|lf|nnn|yazi|vifm) printf '\uf07c' ;;  # fa-folder-open
    tail|less|more|bat|grep|rg|awk|sed|jq)  printf '\uf0f6' ;;  # fa-file-text-o
    mysql|psql|sqlite3|redis-cli|mongosh)   printf '\ue706' ;;  # dev-database
    cargo|rustc|rustup)         printf '\ue7a8' ;;  # dev-rust
    go|gofmt|gopls)             printf '\ue724' ;;  # dev-go
    java|javac|mvn|gradle)      printf '\ue738' ;;  # dev-java
    php|composer)               printf '\ue73d' ;;  # dev-php
    nginx|nginx-master)         printf '\ue776' ;;  # dev-nginx
    code|code-server)           printf '\uf121' ;;  # fa-code
    tmux|tmux-server)           printf '\uf120' ;;  # fa-terminal
    systemctl|systemd|journalctl|dmesg|sysctl|udevadm)  printf '\uf0ad' ;;  # fa-wrench
    apt|apt-get|dpkg|aptitude|dnf|yum|pacman|zypper)    printf '\uf187' ;;  # fa-download
    curl|wget|http|https|aria2c) printf '\uf0ac' ;;  # fa-globe
    ruby|gem|bundle|rails)      printf '\ue739' ;;  # dev-ruby
    lua|luajit)                 printf '\ue620' ;;  # custom-lua
    perl)                       printf '\ue769' ;;  # dev-perl
    make|cmake|ninja|meson|gcc|g\+\+|clang|cc)  printf '\uf121' ;;  # fa-code
    gdb|lldb|strace|perf|valgrind)  printf '\uf188' ;;  # fa-bug
    ping|traceroute|dig|nslookup|nmap|nc|netcat|tcpdump|ss|ip)  printf '\uf1eb' ;;  # fa-wifi
    ansible|terraform|pulumi|vagrant|packer)  printf '\uf085' ;;  # fa-cogs
    openssl|gpg|age|keytool|ssh-keygen)  printf '\uf023' ;;  # fa-lock
    ffmpeg|ffprobe|yt-dlp)      printf '\uf03d' ;;  # fa-video-camera
    *)                          printf '\uf120' ;;  # fa-terminal
  esac
  exit 0
fi

case "$symbol" in
  .session)  printf '◆' ;;
  .prefix)   printf 'P' ;;
  .sync)     printf 'S' ;;
  .zoom)     printf 'Z' ;;
  .cpu)      printf 'C' ;;
  .mem)      printf 'M' ;;
  .disk)     printf 'D' ;;
  .load)     printf 'L' ;;
  .clock)    printf 'T' ;;
  .user)     printf 'u' ;;
  .host)     printf 'h' ;;
  .branch)   printf '§' ;;
  .net)      printf 'n' ;;
  .bell)     printf '!' ;;
  .search)   printf '?' ;;
  .folder)   printf '[]' ;;
  .doc)      printf '|_' ;;
  .alert)    printf '!' ;;
  .up)       printf '^' ;;
  .down)     printf 'v' ;;
  .terminal) printf '>' ;;
  *)         printf '' ;;
esac
