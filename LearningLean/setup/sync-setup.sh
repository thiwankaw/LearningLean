#!/usr/bin/env bash
# Sync setup/ between local working folder and Lean server.
# Usage:
#   ./sync-setup.sh to-remote   # local → 10.10.10.97
#   ./sync-setup.sh to-local    # 10.10.10.97 → local
#   ./sync-setup.sh             # default: to-remote

set -euo pipefail

LOCAL="/Users/thiwanka/learn/lean-code/setup/"
REMOTE="thiwanka@10.10.10.97:/home/thiwanka/new_project/LearningLean/setup/"
SSH=(ssh -o BatchMode=yes -o ConnectTimeout=10)
DIRECTION="${1:-to-remote}"

case "$DIRECTION" in
  to-remote|push)
    rsync -avz -e "${SSH[*]}" "$LOCAL" "$REMOTE"
    echo "Synced: local → remote"
    ;;
  to-local|pull)
    rsync -avz -e "${SSH[*]}" "$REMOTE" "$LOCAL"
    echo "Synced: remote → local"
    ;;
  *)
    echo "Usage: $0 {to-remote|to-local}" >&2
    exit 1
    ;;
esac
