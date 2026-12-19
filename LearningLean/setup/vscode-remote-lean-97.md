# VS Code ↔ Lean Server (lab)

How to set up your **Mac development machine** with VS Code and connect to the Lean project on the lab server `10.10.10.97`.

**Note:** Day-to-day primary host is **`.114`** — see [`lab-primary-host.md`](lab-primary-host.md). Use `.97` as secondary / when you sync from 114 or need more RAM for Mathlib.

Related: [`server-setup-97.md`](server-setup-97.md) (toolchain, power off, git identity).  
For host **114** (now **`192.168.1.193`** on Starlink): see [`vscode-remote-lean-114.md`](vscode-remote-lean-114.md).

**Two-way sync:** usual edits live on `.114` via `sync-setup-114.sh`. Refresh `.97` with `sync-setup-97.sh` when you want 97 updated.

---

## What runs where

| Machine | Role |
|---------|------|
| **Mac (this machine)** | VS Code UI, Remote-SSH client |
| **`10.10.10.97` (Ubuntu)** | Lean 4, Lake, Mathlib cache, lesson `.lean` files |

You edit and see the Infoview in VS Code on the Mac; Lean itself runs **on the server**.

---

## 1. Prerequisites on the Mac

1. **VS Code** installed.
2. Network reachability to the lab host:
   ```bash
   ping -c 2 10.10.10.97
   ssh thiwanka@10.10.10.97
   ```
3. SSH works as user **`thiwanka`** (key-based from this Mac; no password prompt for SSH).

Optional SSH config (`~/.ssh/config`):

```
Host lean-lab
  HostName 10.10.10.97
  User thiwanka
```

Then you can use host alias `lean-lab` in VS Code / `ssh lean-lab`.

---

## 2. Install VS Code extensions

### On the Mac (local)
- **Remote - SSH** (`ms-vscode-remote.remote-ssh`)

### On the remote (after you connect once)
- **Lean 4** (`leanprover.lean4`)

Install Lean 4 **on the SSH remote**, not only locally:
1. Connect to the server (next section).
2. Open Extensions.
3. Choose **Install in SSH: 10.10.10.97** (wording may vary) for **Lean 4**.

---

## 3. Connect to the Lean server

1. Ensure the server is **powered on**.
2. In VS Code: **Remote-SSH: Connect to Host…**  
   - Host: `thiwanka@10.10.10.97` (or `lean-lab` if configured).
3. A new window opens attached to the remote.
4. **File → Open Folder…** →  
   `/home/thiwanka/new_project`
5. Confirm the status bar shows something like **SSH: 10.10.10.97**.

Project layout on the server:

```
/home/thiwanka/new_project/
├── lakefile.toml
├── lean-toolchain          → Lean 4.36.0
├── LearningLean.lean
└── LearningLean/
    ├── lesson-1/starter.lean
    ├── lesson-2/starter.lean
    └── lesson-3/starter.lean   ← current lesson
```

Open a lesson file under `LearningLean/lesson-N/`, e.g.  
`/home/thiwanka/new_project/LearningLean/lesson-3/starter.lean`

---

## 4. Lean Infoview (macOS shortcuts)

With a `.lean` file open on the remote:

| Action | How |
|--------|-----|
| Show Infoview | `Cmd + Shift + Enter` |
| Or | Click the **∀** icon in the editor toolbar |
| Or | Command Palette (`Cmd + Shift + P`) → `Lean 4: Infoview: Display Goal` |

Put the cursor on a tactic line (`rfl`, `rw [h1]`, …) and read the goal under `⊢`.

Coordinates like `starter.lean:5:0` mean **file : line : column**, not the Lean version.

**How to study with Infoview:** place the cursor **before** a tactic, then **on** / after it, and watch the tactic state change (e.g. `⊢ a = c` → after `rw [h1]` → `⊢ b = c` → after `exact h2` → no goals).

**Yellow squiggles** from Mathlib style linters (`linter.style.header`, `linter.style.whitespace`) are usually harmless. Optional silence:
```lean
set_option linter.style.header false
set_option linter.style.whitespace false
```

**Version reminder:** Infoview / status may mention Lake **5.0.0**; that is the build tool. Language version for this project is Lean **4.36.0**.

---

## 5. First-time / slow open notes

- First open of a Mathlib project can take a while (Lean server + cache under `.lake`).
- Always open the **project root** (`~/new_project`), not a random single file outside it, so the pinned `lean-toolchain` (4.36.0) is used.
- Local copies under `/Users/thiwanka/learn/lean-code/lessons/` are for notes/backup; **run Lean on the remote** folder.

---

## 6. Quick checklist

- [ ] Server up (`ping 10.10.10.97`)
- [ ] `ssh thiwanka@10.10.10.97` works
- [ ] VS Code: Remote-SSH connected
- [ ] Folder open: `/home/thiwanka/new_project`
- [ ] Extension **Lean 4** installed **on remote**
- [ ] Infoview opens; cursor on a tactic shows a goal

---

## 7. Common problems

| Symptom | Likely fix |
|---------|------------|
| Can’t connect | Server off; or VPN/lab network; try `ping` / `ssh` |
| No Infoview / “Lean not found” | Install **Lean 4** extension on the **remote**; reopen folder `~/new_project` |
| Wrong Lean version / downloading odd toolchain | Open project root so `lean-toolchain` applies |
| Confused by “5.0.0” | That is **Lake**, not Lean; project Lean is **4.36.0** |
| Red error on `ℕ` without Mathlib | Use `Nat` in early lessons, or `import Mathlib` |
| Old path `NewProject` missing | Package folder is now **`LearningLean`** |
| Want passwordless SSH from Mac | Optional: add your Mac’s public key to `thiwanka@10.10.10.97` `~/.ssh/authorized_keys` |

---

## 8. Disconnect / shut down

- Close the remote VS Code window when done editing (optional).
- To **power off** the lab host, see [`server-setup-97.md`](server-setup-97.md) (Keychain; do not store passwords in markdown).
