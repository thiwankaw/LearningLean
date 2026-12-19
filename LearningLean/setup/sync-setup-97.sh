#!/usr/bin/env bash
# Sync setup/ between local working folder and Lean server 10.10.10.97.
# Usage:
#   ./sync-setup-97.sh to-remote   # local → 10.10.10.97
#   ./sync-setup-97.sh to-local    # 10.10.10.97 → local
#   ./sync-setup-97.sh             # default: to-remote
#
# Companion: sync-setup-114.sh targets host 114 at 192.168.1.193 (Starlink)

set -euo pipefail

LOCAL="/Users/thiwanka/learn/lean-code/setup/"
REMOTE="thiwanka@10.10.10.97:/home/thiwanka/new_project/LearningLean/setup/"
SSH=(ssh -o BatchMode=yes -o ConnectTimeout=10)
DIRECTION="${1:-to-remote}"

case "$DIRECTION" in
  to-remote|push)
    rsync -avz --delete -e "${SSH[*]}" "$LOCAL" "$REMOTE"
    echo "Synced: local → 10.10.10.97"
    ;;
  to-local|pull)
    rsync -avz --delete -e "${SSH[*]}" "$REMOTE" "$LOCAL"
    echo "Synced: 10.10.10.97 → local"
    ;;
  *)
    echo "Usage: $0 {to-remote|to-local}" >&2
    exit 1
    ;;
esac
