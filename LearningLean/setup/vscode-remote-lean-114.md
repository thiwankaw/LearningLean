# VS Code ↔ Lean Server (host 114 / Starlink)

How to set up your **Mac** with VS Code and connect to the Lean project on host **114** (CAKE POS V3) at **`192.168.1.193`** (Starlink).

**Former lab IP:** `10.10.10.114` — do not use while this box is on Starlink.

**Primary day-to-day host (from 2026-12-18):** **`.114`** — see [`lab-primary-host.md`](lab-primary-host.md).  
**Windows 10 client:** [`vscode-remote-lean-114-windows.md`](vscode-remote-lean-114-windows.md).  
Secondary / sync target: **`.97`** — [`vscode-remote-lean-97.md`](vscode-remote-lean-97.md).  
Host setup: [`server-setup-114.md`](server-setup-114.md). Hardware compare: [`lab-hosts-os-kernel.md`](lab-hosts-os-kernel.md).

**Two-way sync:** after editing `setup/`, push to `.114` with `sync-setup-114.sh`. Sync to `.97` later with `sync-setup-97.sh` when you want 97 updated.

---

## What runs where

| Machine | Role |
|---------|------|
| **Mac (this machine)** | VS Code UI, Remote-SSH client |
| **`192.168.1.193` (Ubuntu)** | Lean 4, Lake, Mathlib cache, lesson `.lean` files |

You edit and see the Infoview in VS Code on the Mac; Lean itself runs **on `.114`**.

**Note:** `.114` has **~3.7 GiB RAM** (vs ~7.5 GiB on `.97`) and a slower CPU (Celeron J1900). Infoview / Mathlib may feel slower; prefer `.97` for heavy work.

---

## 1. Prerequisites on the Mac

1. **VS Code** installed.
2. Network reachability:
   ```bash
   ping -c 2 192.168.1.193
   ssh thiwanka@192.168.1.193
   ```
3. SSH works as user **`thiwanka`** (key-based from this Mac).

Optional SSH config (`~/.ssh/config`):

```
Host lean-114
  HostName 192.168.1.193
  User thiwanka
```

Then use host alias `lean-114` in VS Code / `ssh lean-114`.

---

## 2. Install VS Code extensions

### On the Mac (local)
- **Remote - SSH** (`ms-vscode-remote.remote-ssh`)

### On the remote (after you connect once)
- **Lean 4** (`leanprover.lean4`)

Install Lean 4 **on the SSH remote** `.114`, not only locally:
1. Connect to `192.168.1.193` (next section).
2. Open Extensions.
3. Choose **Install in SSH: 192.168.1.193** (wording may vary) for **Lean 4**.

(Installing on `.97` does **not** automatically install on `.114` — each SSH host needs its own Lean 4 extension.)

---

## 3. Connect to 192.168.1.193

1. Ensure the server is **powered on**.
2. In VS Code: **Remote-SSH: Connect to Host…**  
   - Host: `thiwanka@192.168.1.193` (or `lean-114` if configured).
3. A new window opens attached to the remote.
4. **File → Open Folder…** →  
   `/home/thiwanka/new_project`
5. Confirm the status bar shows something like **SSH: 192.168.1.193**.

Project layout (rsynced from `.97`):

```
/home/thiwanka/new_project/
├── lakefile.toml
├── lean-toolchain          → Lean 4.36.0
├── LearningLean.lean
└── LearningLean/
    ├── lesson-1/starter.lean
    ├── lesson-2/starter.lean
    ├── lesson-3/starter.lean
    └── setup/
```

Open a lesson file, e.g.  
`/home/thiwanka/new_project/LearningLean/lesson-3/starter.lean`

---

## 4. Lean Infoview (macOS shortcuts)

Same as on `.97`:

| Action | How |
|--------|-----|
| Show Infoview | `Cmd + Shift + Enter` |
| Or | Click the **∀** icon in the editor toolbar |
| Or | Command Palette (`Cmd + Shift + P`) → `Lean 4: Infoview: Display Goal` |

Put the caret on a tactic line (`rfl`, `rw [h1]`, …) and read the goal under `⊢`.

Coordinates like `starter.lean:5:0` mean **file : line : column**, not the Lean version.

**How to study with Infoview:** place the caret **before** a tactic, then **on** / after it, and watch the tactic state change.

**Yellow squiggles** from Mathlib style linters are usually harmless. Optional:

```lean
set_option linter.style.header false
set_option linter.style.whitespace false
```

**Versions:** Lake **5.0.0** (build tool); project Lean **4.36.0**.

---

## 5. First-time / slow open notes

- First open can be slow (Lean server + `.lake` ~7.4G on a **3.7 GiB RAM** machine — expect swapping).
- Always open the **project root** (`~/new_project`) so `lean-toolchain` applies.
- Local copies under `/Users/thiwanka/learn/lean-code/lessons/` are notes/backup; **run Lean on the remote** folder.

---

## 6. Quick checklist

- [ ] Server up (`ping 192.168.1.193`)
- [ ] `ssh thiwanka@192.168.1.193` works
- [ ] VS Code: Remote-SSH connected to **114**
- [ ] Folder open: `/home/thiwanka/new_project`
- [ ] Extension **Lean 4** installed **on remote 114**
- [ ] Infoview opens; caret on a tactic shows a goal

---

## 7. Common problems

| Symptom | Likely fix |
|---------|------------|
| Can’t connect | Server off; lab network; try `ping` / `ssh` |
| No Infoview / “Lean not found” | Install **Lean 4** on **this** SSH host (114); reopen `~/new_project` |
| Wrong Lean version / odd download | Open project root so `lean-toolchain` applies |
| Very slow / thrashing | Normal on 3.7 GiB + Mathlib; use **`.97`** for heavy sessions |
| Confused by “5.0.0” | That is **Lake**, not Lean; project Lean is **4.36.0** |
| Red error on `ℕ` without Mathlib | Use `Nat` in early lessons, or `import Mathlib` |
| Old path `NewProject` missing | Package folder is **`LearningLean`** |

---

## 8. Disconnect / shut down

- Close the remote VS Code window when done (optional).
- Power off: see [`server-setup-114.md`](server-setup-114.md) (Keychain `lean-lab-10.10.10.114-sudo`; do not store passwords in markdown).
