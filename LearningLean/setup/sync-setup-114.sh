#!/usr/bin/env bash
# Sync setup/ between local working folder and Lean host "114"
# (current Starlink IP 192.168.1.193; formerly 10.10.10.114 on lab LAN).
# Usage:
#   ./sync-setup-114.sh to-remote   # local → host
#   ./sync-setup-114.sh to-local    # host → local
#   ./sync-setup-114.sh             # default: to-remote
#
# Companion: sync-setup-97.sh targets 10.10.10.97

set -euo pipefail

HOST="${LEAN_114_HOST:-192.168.1.193}"
LOCAL="/Users/thiwanka/learn/lean-code/setup/"
REMOTE="thiwanka@${HOST}:/home/thiwanka/new_project/LearningLean/setup/"
SSH=(ssh -o BatchMode=yes -o ConnectTimeout=10)
DIRECTION="${1:-to-remote}"

case "$DIRECTION" in
  to-remote|push)
    rsync -avz --delete -e "${SSH[*]}" "$LOCAL" "$REMOTE"
    echo "Synced: local → ${HOST}"
    ;;
  to-local|pull)
    rsync -avz --delete -e "${SSH[*]}" "$REMOTE" "$LOCAL"
    echo "Synced: ${HOST} → local"
    ;;
  *)
    echo "Usage: $0 {to-remote|to-local}" >&2
    exit 1
    ;;
esac
