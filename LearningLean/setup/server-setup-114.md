# Lean lab server — 10.10.10.114

Setup notes for host **`10.10.10.114`** (CAKE POS V3).  
Primary Lean lesson host remains **`10.10.10.97`** — see [`server-setup.md`](server-setup.md).  
OS/kernel compare: [`lab-hosts-os-kernel.md`](lab-hosts-os-kernel.md).

**Living document:** update when this host’s toolchain, project, or resources change. Keep local ↔ `10.10.10.97` `LearningLean/setup/` in sync via `sync-setup.sh`.

---

## Machine

| Item | Value |
|------|--------|
| **IP** | `10.10.10.114` |
| **OS** | Ubuntu 24.04.5 LTS (Noble) — same as `.97` |
| **Kernel** | `6.8.0-155-generic` — same as `.97` |
| **Arch** | `x86_64` |
| **Hardware** | CAKE Corporation **POS V3** |
| **SSH user** | `thiwanka` (non-root; key-based from this Mac) |
| **Hostname** | `thiwanka` |
| **RAM** | ~**3.7 GiB** (less than `.97` ~7.6 GiB) |
| **Swap** | ~**3.7 GiB** (`/swap.img`) |
| **Disk /** | ~28 GiB LV (check with `df -h /`) |

```bash
ssh thiwanka@10.10.10.114
```

`root@10.10.10.114` SSH from this Mac is **not** key-authorized; use `thiwanka` + sudo.

---

## Sudo / power off

Password is in **macOS Keychain** (not in markdown). Same lab password as `.97`.

- Keychain service: `lean-lab-10.10.10.114-sudo`
- Account: `thiwanka`

```bash
PW=$(security find-generic-password -a thiwanka -s lean-lab-10.10.10.114-sudo -w)
ssh thiwanka@10.10.10.114 "echo \"$PW\" | sudo -S shutdown -h now"
unset PW
```

---

## Components (target vs status)

Aligned with what `.97` uses for Lean lessons:

| Component | Target | Status on `.114` (2026-12-18) |
|-----------|--------|-------------------------------|
| `git` | installed | **OK** (`1:2.43.0-1ubuntu7.5`) |
| `curl` | installed | **OK** (`8.5.0-2ubuntu10.17`) |
| `elan` | 4.5.0 under `~/.elan` | **OK** (`elan 4.5.0`); PATH in `~/.bashrc` / `~/.profile` |
| Lean toolchain | `leanprover/lean4:v4.36.0` | **In progress / incomplete** — default set to v4.36.0; binaries not ready yet (`elan toolchain install` may still be running) |
| Lake | 5.0.0 (with Lean 4.36.0) | **Blocked** until toolchain install finishes |
| Project `~/new_project` | Lake + Mathlib + `LearningLean/` lessons | **Empty dir only** — not copied from `.97` yet |
| Mathlib `.lake` cache | `lake exe cache get` | **Not done** — note **low RAM (3.7 GiB)**; prefer cache from `.97` or expect slow/OOM risk |

### Finish toolchain (if Lean missing)

```bash
ssh thiwanka@10.10.10.114
export PATH="$HOME/.elan/bin:$PATH"
elan default leanprover/lean4:v4.36.0
elan toolchain install leanprover/lean4:v4.36.0
lean --version    # expect 4.36.0
lake --version
```

### Bring over the lesson project from `.97`

Do **not** copy `.lake` unless disk/RAM allow (~multi‑GB):

```bash
# from Mac (example)
rsync -avz --exclude '.lake' --exclude '.git' \
  thiwanka@10.10.10.97:/home/thiwanka/new_project/ \
  thiwanka@10.10.10.114:/home/thiwanka/new_project/

# then on 114:
ssh thiwanka@10.10.10.114
export PATH="$HOME/.elan/bin:$PATH"
cd ~/new_project
# optional / heavy: lake exe cache get
```

Or clone from GitHub once push auth works: `thiwankaw/LearningLean`.

---

## VS Code

Same flow as [`vscode-remote-lean.md`](vscode-remote-lean.md), but connect to **`thiwanka@10.10.10.114`** and open `/home/thiwanka/new_project` once the project exists.

- Local: **Remote - SSH**
- On remote: **Lean 4** (`leanprover.lean4`) installed **on the SSH host**

Optional `~/.ssh/config`:

```
Host lean-114
  HostName 10.10.10.114
  User thiwanka
```

---

## Git identity (match `.97` when using git here)

```bash
git config --global user.name "thiwankaw"
git config --global user.email "thiwankaw@gmail.com"
```

Ensure project `.gitignore` contains `/.lake` before committing.

---

## Quick checks

```bash
ssh thiwanka@10.10.10.114
export PATH="$HOME/.elan/bin:$PATH"
elan --version
lean --version
lake --version
cd ~/new_project && cat lean-toolchain   # expect v4.36.0 when project present
free -h
```

---

## Related

- Primary Lean host (`.97`): [`server-setup.md`](server-setup.md)
- VS Code guide: [`vscode-remote-lean.md`](vscode-remote-lean.md)
- OS/kernel table: [`lab-hosts-os-kernel.md`](lab-hosts-os-kernel.md)
