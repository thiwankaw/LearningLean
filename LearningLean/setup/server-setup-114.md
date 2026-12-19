# Lean lab server — host “114” (Starlink)

Setup notes for the CAKE POS V3 box (nicknamed **114**) — **primary day-to-day Lean host** (see [`lab-primary-host.md`](lab-primary-host.md)).

| Network | Address |
|---------|---------|
| **Current (Starlink, from 2026-12-19)** | **`192.168.1.193`** |
| Former lab LAN | `10.10.10.114` (do not use while on Starlink) |

Secondary: **`10.10.10.97`** — [`server-setup-97.md`](server-setup-97.md).  
OS/kernel compare: [`lab-hosts-os-kernel.md`](lab-hosts-os-kernel.md).

**Living document:** update when this host’s IP, toolchain, project, or resources change.

**Two-way setup sync:** after any edit to `setup/`, sync this host with:

```bash
bash /Users/thiwanka/learn/lean-code/setup/sync-setup-114.sh to-remote   # local → host
bash /Users/thiwanka/learn/lean-code/setup/sync-setup-114.sh to-local    # host → local
```

(`.97` uses `sync-setup-97.sh`. Prefer keeping local as source of truth.)

---

## Machine

| Item | Value |
|------|--------|
| **IP (current)** | **`192.168.1.193`** (Starlink) |
| **IP (former)** | `10.10.10.114` (lab `10.10.10.x`) |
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
ssh thiwanka@192.168.1.193
```

`root@…` SSH from this Mac is **not** key-authorized; use `thiwanka` + sudo.

---

## Sudo / power off

Password is in **macOS Keychain** (not in markdown). Same lab password as `.97`.

- Keychain service: `lean-lab-10.10.10.114-sudo` (name kept; machine is the same box)
- Account: `thiwanka`

```bash
PW=$(security find-generic-password -a thiwanka -s lean-lab-10.10.10.114-sudo -w)
ssh thiwanka@192.168.1.193 "echo \"$PW\" | sudo -S shutdown -h now"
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
| Lean toolchain | `leanprover/lean4:v4.36.0` | **OK** (installed ~3.1G under `~/.elan/toolchains/…v4.36.0`) |
| Lake | 5.0.0 (with Lean 4.36.0) | **OK** |
| Project `~/new_project` | Lake + Mathlib + `LearningLean/` lessons | **OK** — rsynced from `.97` (lessons 1–3 + `setup/`) |
| Mathlib `.lake` cache | present under `~/new_project/.lake` | **OK** (~7.4G rsynced from `.97`); host still has only **~3.7 GiB RAM** — expect slower Lean/Infoview than `.97` |

### Finish toolchain (if Lean missing)

```bash
ssh thiwanka@192.168.1.193
export PATH="$HOME/.elan/bin:$PATH"
elan default leanprover/lean4:v4.36.0
elan toolchain install leanprover/lean4:v4.36.0
lean --version    # expect 4.36.0
lake --version
```

### Project copy (done)

`~/new_project` was **rsynced from `.97` → `.114`** (includes `.lake` ~7.4G). Verified: `lean-toolchain` = `v4.36.0`, `LearningLean/lesson-{1,2,3}`, and `lake env lean LearningLean/lesson-3/starter.lean` runs (only expected `sorry` warnings).

To refresh later from `.97`:

```bash
rsync -avz thiwanka@10.10.10.97:/home/thiwanka/new_project/ \
  thiwanka@192.168.1.193:/home/thiwanka/new_project/
```

---

## VS Code

Full walkthrough for this host: [`vscode-remote-lean-114.md`](vscode-remote-lean-114.md).

- Connect to **`thiwanka@192.168.1.193`**, open `/home/thiwanka/new_project`
- Local: **Remote - SSH**; on remote: **Lean 4** installed **on SSH host 114**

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
ssh thiwanka@192.168.1.193
export PATH="$HOME/.elan/bin:$PATH"
elan --version
lean --version
lake --version
cd ~/new_project && cat lean-toolchain   # expect v4.36.0 when project present
free -h
```

---

## Related

- Primary Lean host (`.97`): [`server-setup-97.md`](server-setup-97.md)
- VS Code guide: [`vscode-remote-lean-97.md`](vscode-remote-lean-97.md)
- OS/kernel table: [`lab-hosts-os-kernel.md`](lab-hosts-os-kernel.md)
