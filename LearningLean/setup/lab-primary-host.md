# Lab primary host preference

**Updated:** 2026-12-18

| Role | Host | Notes |
|------|------|--------|
| **Primary (only host up)** | **`10.10.10.114`** | Day-to-day Lean / VS Code Remote — **only available host for now** |
| **Offline for a while** | `10.10.10.97` | Not expected up; skip SSH/sync to 97 until it returns |

## Working habit

1. Edit / study on **`.114`** (`~/new_project`, VS Code Remote-SSH).
2. Keep local `setup/` in sync with **114 only** via `sync-setup-114.sh`.
3. Do **not** try `sync-setup-97.sh` or SSH to `.97` while it is down. When `.97` is back, sync 114 → 97 (or local → 97) if asked.

## Sync helpers

```bash
# setup/ docs: local ↔ 114 (current only path)
bash /Users/thiwanka/learn/lean-code/setup/sync-setup-114.sh to-remote
bash /Users/thiwanka/learn/lean-code/setup/sync-setup-114.sh to-local

# setup/ docs: local ↔ 97 — defer until 97 is back up
# bash /Users/thiwanka/learn/lean-code/setup/sync-setup-97.sh to-remote
```

For the full Lean project (`~/new_project`), use `rsync` between hosts only when **both** are up and you ask.

## Related

- VS Code on 114 (Mac): [`vscode-remote-lean-114.md`](vscode-remote-lean-114.md)
- VS Code on 114 (Windows 10): [`vscode-remote-lean-114-windows.md`](vscode-remote-lean-114-windows.md)
- VS Code on 97: [`vscode-remote-lean-97.md`](vscode-remote-lean-97.md) (reference only while 97 is down)
- Hardware compare: [`lab-hosts-os-kernel.md`](lab-hosts-os-kernel.md)
