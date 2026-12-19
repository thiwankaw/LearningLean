# Lean 4 Server & Environment Setup

Setup notes only (not lesson content). Lessons live under `lessons/` locally and `LearningLean/lesson-N/` on the remote.

**Role:** secondary host — day-to-day Lean is on **`.114`** ([`lab-primary-host.md`](lab-primary-host.md)). Sync here from 114/local when you want 97 updated.

**VS Code on the Mac ↔ this server:** see [`vscode-remote-lean-97.md`](vscode-remote-lean-97.md).  
**Lab host OS/kernel compare (97 vs 114):** see [`lab-hosts-os-kernel.md`](lab-hosts-os-kernel.md).  
**Primary host (Starlink `192.168.1.193`, formerly `10.10.10.114`):** see [`server-setup-114.md`](server-setup-114.md).

**Living document (always update — no reminder needed):** update when the server, toolchain, VS Code setup, project layout, or sync workflow changes.

**Two-way sync (immediate):** `setup/` lives in two places and must stay identical. After **any** edit on either side, sync to the other **right away** (do not wait to be asked):

| Side | Path |
|------|------|
| Local | `/Users/thiwanka/learn/lean-code/setup/` |
| Remote | `/home/thiwanka/new_project/LearningLean/setup/` |

```bash
# local → remote
rsync -avz /Users/thiwanka/learn/lean-code/setup/ \
  thiwanka@10.10.10.97:/home/thiwanka/new_project/LearningLean/setup/

# remote → local
rsync -avz thiwanka@10.10.10.97:/home/thiwanka/new_project/LearningLean/setup/ \
  /Users/thiwanka/learn/lean-code/setup/
```

Or: `bash /Users/thiwanka/learn/lean-code/setup/sync-setup-97.sh to-remote` / `to-local`.  
For host 114 (`192.168.1.193`): `sync-setup-114.sh` (same usage).

---

## Machines

| Role | Details |
|------|---------|
| **Server** | Ubuntu 24.04 at `10.10.10.97` |
| **SSH user** | `thiwanka` (non-root; SSH from this Mac is key-based / no password prompt) |
| **Client** | macOS + VS Code |

**Server notes**
- `git` / `curl` were installed as root; **`elan` / Lean toolchains** are under `/home/thiwanka/.elan` for user `thiwanka`
- Resources (approx.): **~7.6 GB RAM**, **4 GB swap** (`/swap.img`)

SSH example:
```bash
ssh thiwanka@10.10.10.97
```

**Learning preferences** (for anyone continuing lessons)
- Practical, step-by-step explanations with Infoview checks
- Prefer manual tactics (`rfl`, `exact`, `rw`, …) over automation (`ring`) until foundations are solid

**Git (on `10.10.10.97`, project `~/new_project` → GitHub `thiwankaw/LearningLean`):**
- `user.name`: `thiwankaw`
- `user.email`: `thiwankaw@gmail.com`
- Ensure `.gitignore` contains `/.lake` before committing

**Power off** (as `thiwanka`; sudo password is in **macOS Keychain**, not in any markdown):

- Keychain service: `lean-lab-10.10.10.97-sudo`
- Account: `thiwanka`

```bash
# retrieve on this Mac only (do not paste into docs/chat logs)
security find-generic-password -a thiwanka -s lean-lab-10.10.10.97-sudo -w

# shut down host (password read locally, then sent to remote sudo)
PW=$(security find-generic-password -a thiwanka -s lean-lab-10.10.10.97-sudo -w)
ssh thiwanka@10.10.10.97 "echo \"$PW\" | sudo -S shutdown -h now"
unset PW
```

`root@10.10.10.97` SSH from this Mac is not key-authorized; use `thiwanka` + sudo instead.

---

## VS Code

Full walkthrough: [`vscode-remote-lean-97.md`](vscode-remote-lean-97.md).

- Extension (local): **Remote - SSH**
- Extension (on remote host): **Lean 4** (`leanprover.lean4`)
- Connect to `thiwanka@10.10.10.97`, then open `/home/thiwanka/new_project`

### Lean Infoview (macOS)
- `Cmd + Shift + Enter`, or
- Click the `∀` icon in the editor toolbar, or
- Command Palette (`Cmd + Shift + P`) → `Lean 4: Infoview: Display Goal`

Infoview coordinates like `Basic.lean:5:0` mean **file : line : column**, not the Lean version.

---

## Toolchain (on the server)

Installed under `/home/thiwanka/.elan` for user `thiwanka`.

| Tool | Version (as of this guide) |
|------|----------------------------|
| `elan` | 4.5.0 |
| `Lake` | 5.0.0 (build tool — **not** the Lean language version) |
| `Lean` (project) | **4.36.0** |

Important:
- The **project** pins Lean via `lean-toolchain` → `leanprover/lean4:v4.36.0`
- The **default** elan channel may be `stable` (e.g. 4.37.0). Always work **inside the project directory** so you use 4.36.0, not a random download of another version.
- Do not confuse **Lean 4.36.0** with **Lake 5.0.0**.

Quick checks:
```bash
ssh thiwanka@10.10.10.97
export PATH="$HOME/.elan/bin:$PATH"
cd ~/new_project
cat lean-toolchain    # should show v4.36.0
lake --version
lean --version
```

Always run `lake` / `lean` from inside `~/new_project` so the pinned 4.36.0 toolchain is used.

---

## Project

- Path: `/home/thiwanka/new_project`
- Created with: `lake new new_project math` (package folder later renamed **`LearningLean`**)
- Mathlib cache: `lake exe cache get` (thousands of precompiled `.olean` files under `.lake` — do not commit)
- Package sources live under: `LearningLean/`
- Early one-off files `Basic.lean` / `proof1.lean` were removed; work lives in `LearningLean/lesson-*/`

### Paths
```
# Remote (run Lean / Infoview here)
/home/thiwanka/new_project/LearningLean/
├── lesson-1/
├── lesson-2/
└── lesson-3/

# Also on remote (same docs, in git):
# /home/thiwanka/new_project/LearningLean/setup/

# Local working folder
/Users/thiwanka/learn/lean-code/
├── setup/                    ← this folder (server setup docs)
├── lessons/                  ← lesson copies only
│   ├── lesson-1/
│   ├── lesson-2/
│   └── lesson-3/
├── doc/                      ← reference PDFs (do not overwrite)
└── new-doc/                  ← future rebuilt PDFs only
```

### Re-sync lessons only (not full project / `.lake`)
```bash
rsync -avz thiwanka@10.10.10.97:/home/thiwanka/new_project/LearningLean/lesson-1/ \
  /Users/thiwanka/learn/lean-code/lessons/lesson-1/
rsync -avz thiwanka@10.10.10.97:/home/thiwanka/new_project/LearningLean/lesson-2/ \
  /Users/thiwanka/learn/lean-code/lessons/lesson-2/
rsync -avz thiwanka@10.10.10.97:/home/thiwanka/new_project/LearningLean/lesson-3/ \
  /Users/thiwanka/learn/lean-code/lessons/lesson-3/
```

---

## Related files

- VS Code ↔ server: [`vscode-remote-lean-97.md`](vscode-remote-lean-97.md)
- Learning notes (concepts): `lean_4_study_guide.md` at repo root
- Per-lesson notes: `lessons/lesson-N/study-guide.md`
