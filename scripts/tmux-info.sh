#!/usr/bin/env bash
# tmux-ultimate system dashboard (prefix + i). A quick, dependency-light
# overview of the host: cpu, memory, disk, load, network, top processes.
set -uo pipefail

b() { printf '\033[1m%s\033[0m\n' "$*"; }

b "tmux-ultimate · system dashboard"
printf '%s\n' "host: $(hostname -s)  user: $(id -un)  up: $(uptime -p 2>/dev/null || uptime)"
echo

b "CPU"
grep -m1 'model name' /proc/cpuinfo 2>/dev/null | sed 's/model name[[:space:]]*:[[:space:]]*/  /'
printf '  load: %s\n' "$(cut -d' ' -f1-3 /proc/loadavg 2>/dev/null)"
echo

b "MEMORY"
free -h 2>/dev/null | sed 's/^/  /' || cat /proc/meminfo | head -n3
echo

b "DISK"
df -h -x tmpfs -x devtmpfs -x overlay 2>/dev/null | sed 's/^/  /' || df -h | sed 's/^/  /'
echo

b "NETWORK"
ip -brief addr 2>/dev/null | sed 's/^/  /' || hostname -I 2>/dev/null | sed 's/^/  ips: /'
echo

b "TOP PROCESSES (by cpu)"
ps -eo pid,pcpu,pmem,comm --sort=-pcpu 2>/dev/null | head -n 8 | sed 's/^/  /'
echo

b "TMUX"
tmux list-sessions -F '  #{session_name}: #{session_windows} windows (attached=#{session_attached})' 2>/dev/null
