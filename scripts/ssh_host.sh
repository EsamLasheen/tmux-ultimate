#!/usr/bin/env bash
# Show SSH connection info if inside an SSH session
[ -z "$SSH_CLIENT" ] && [ -z "$SSH_TTY" ] && exit 0

remote_ip=$(echo "$SSH_CLIENT" | awk '{print $1}')
echo "#[fg=#ff9e64]󰣀 ${remote_ip}"
