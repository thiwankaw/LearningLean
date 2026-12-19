# Lab primary host preference

**Updated:** 2026-12-19

| Role | Host | Notes |
|------|------|--------|
| **Primary (only host up)** | **CAKE POS “114”** at **`192.168.1.193`** | On **Starlink** LAN (from 2026-12-19). Day-to-day Lean / VS Code Remote |
| **Former lab IP** | `10.10.10.114` | Same machine on the old `10.10.10.x` lab network — **do not use** while on Starlink |
| **Offline for a while** | `10.10.10.97` | Not expected up; skip SSH/sync until it returns |

## Connect

```bash
ssh thiwanka@192.168.1.193
```

VS Code Remote-SSH host: `thiwanka@192.168.1.193`  
Project folder: `/home/thiwanka/new_project`

## Working habit

1. Edit / study on this host (`~/new_project`, VS Code Remote-SSH).
2. Keep local `setup/` in sync via `sync-setup-114.sh` (targets **`192.168.1.193`**).
3. Do **not** try `sync-setup-97.sh` or SSH to `.97` while it is down.

## Sync helpers

```bash
# setup/ docs: local ↔ primary host (current only path)
bash /Users/thiwanka/learn/lean-code/setup/sync-setup-114.sh to-remote
bash /Users/thiwanka/learn/lean-code/setup/sync-setup-114.sh to-local
```

## Related

- VS Code (Mac): [`vscode-remote-lean-114.md`](vscode-remote-lean-114.md)
- VS Code (Windows 10): [`vscode-remote-lean-114-windows.md`](vscode-remote-lean-114-windows.md)
- Server notes: [`server-setup-114.md`](server-setup-114.md)
- Hardware compare: [`lab-hosts-os-kernel.md`](lab-hosts-os-kernel.md)
