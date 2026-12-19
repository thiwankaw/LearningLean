# VS Code (Windows 10) ↔ Lean Server (host 114 / Starlink)

How to set up a **Windows 10 PC** with VS Code and connect to the Lean project on host **114** at **`192.168.1.193`** (Starlink).

**Former lab IP:** `10.10.10.114` — do not use while this box is on Starlink.

**Primary host:** **`.114`** — see [`lab-primary-host.md`](lab-primary-host.md).  
Mac version of this guide: [`vscode-remote-lean-114.md`](vscode-remote-lean-114.md).  
Host setup: [`server-setup-114.md`](server-setup-114.md).

---

## What runs where

| Machine | Role |
|---------|------|
| **Windows 10 PC** | VS Code UI, Remote-SSH client |
| **`192.168.1.193` (Ubuntu)** | Lean 4, Lake, Mathlib cache, lesson `.lean` files |

You edit and see Infoview in VS Code on Windows; Lean runs **on `.114`**.

**Note:** `.114` has **~3.7 GiB RAM**. Infoview / Mathlib can feel slow; expect high CPU briefly after opening a project or reconnecting.

---

## 1. Prerequisites on Windows 10

1. **VS Code** — [https://code.visualstudio.com/](https://code.visualstudio.com/) (stable).
2. **OpenSSH Client** (usually already installed on Windows 10):
   - Settings → **Apps** → **Optional features** → ensure **OpenSSH Client** is installed.
   - Or PowerShell (Admin):
     ```powershell
     Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0
     ```
3. Lab network reachability (same LAN / VPN as `10.10.10.x`):
   ```powershell
   ping 192.168.1.193
   ssh thiwanka@192.168.1.193
   ```

SSH user on the server: **`thiwanka`**. Prefer **key-based** login (next section). Do not store sudo/SSH passwords in this markdown.

---

## 2. SSH key from Windows → 114

In **PowerShell** (or Command Prompt):

```powershell
# Create a key if you do not have one yet (press Enter for defaults; set a passphrase if you want)
ssh-keygen -t ed25519 -C "windows-lean-114"

# Show the public key, then add it on 114 (see below)
Get-Content $env:USERPROFILE\.ssh\id_ed25519.pub
```

On **114** (from a machine that already has access, or once password login works once):

```bash
mkdir -p ~/.ssh && chmod 700 ~/.ssh
echo 'PASTE_WINDOWS_PUBLIC_KEY_HERE' >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
```

Test from Windows:

```powershell
ssh thiwanka@192.168.1.193
```

### Optional SSH config (Windows)

Create/edit: `C:\Users\<YourWindowsUser>\.ssh\config`

```
Host lean-114
  HostName 192.168.1.193
  User thiwanka
  IdentityFile ~/.ssh/id_ed25519
```

Then: `ssh lean-114` or pick **lean-114** in VS Code Remote-SSH.

---

## 3. Install VS Code extensions

### On Windows (local)
- **Remote - SSH** (`ms-vscode-remote.remote-ssh`)

### On the remote (after you connect once)
- **Lean 4** (`leanprover.lean4`)

Install Lean 4 **on the SSH host `.114`**, not only on Windows:

1. Connect to `192.168.1.193` (next section).
2. Open **Extensions**.
3. Choose **Install in SSH: 192.168.1.193** for **Lean 4**.

(A Mac or another PC that already has Lean 4 on `.114` does **not** remove this step if this Windows VS Code server profile is fresh — if Infoview is missing, reinstall Lean 4 on that SSH host.)

---

## 4. Connect to 192.168.1.193

1. Ensure the server is **powered on**.
2. In VS Code: **Remote-SSH: Connect to Host…**  
   - Host: `thiwanka@192.168.1.193` (or `lean-114`).
3. A new window opens attached to the remote.
4. **File → Open Folder…** →  
   `/home/thiwanka/new_project`
5. Status bar should show something like **SSH: 192.168.1.193**.

Project layout:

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

## 5. Lean Infoview (Windows shortcuts)

| Action | How |
|--------|-----|
| Show Infoview | `Ctrl + Shift + Enter` |
| Or | Click the **∀** icon in the editor toolbar |
| Or | Command Palette (`Ctrl + Shift + P`) → `Lean 4: Infoview: Display Goal` |

Put the caret on a tactic line (`rfl`, `rw [h1]`, …) and read the goal under `⊢`.

**Yellow squiggles** from Mathlib style linters are usually harmless.

**Versions:** Lake **5.0.0**; project Lean **4.36.0**.

---

## 6. First-time / slow open notes

- First open can be slow (Lean server + `.lake` ~7.4G on **3.7 GiB RAM** — expect CPU spikes and some swap).
- Always open the **project root** (`~/new_project`) so `lean-toolchain` applies.
- Closing `.lean` tabs does not always stop Lean; disconnect Remote-SSH when idle to free CPU/RAM on `.114`.

---

## 7. Quick checklist

- [ ] Windows OpenSSH Client installed
- [ ] `ping 192.168.1.193` works
- [ ] `ssh thiwanka@192.168.1.193` works (key preferred)
- [ ] VS Code: Remote-SSH connected to **114**
- [ ] Folder open: `/home/thiwanka/new_project`
- [ ] Extension **Lean 4** installed **on remote 114**
- [ ] Infoview opens (`Ctrl + Shift + Enter`); caret on a tactic shows a goal

---

## 8. Common problems

| Symptom | Likely fix |
|---------|------------|
| Can’t ping / SSH | Server off; PC not on lab network; Windows firewall rarely blocks outbound SSH |
| Permission denied (publickey) | Add Windows `id_ed25519.pub` to `~/.ssh/authorized_keys` on 114 |
| No Infoview / “Lean not found” | **Install Lean 4 on SSH: 114**; reopen `~/new_project` |
| Wrong Lean version | Open project root so `lean-toolchain` applies |
| Very slow / high CPU when “idle” | Lean server still running after Remote connect; disconnect VS Code Remote when done |
| Confused by “5.0.0” | That is **Lake**, not Lean; project Lean is **4.36.0** |
| Red error on `ℕ` without Mathlib | Use `Nat` in early lessons, or `import Mathlib` |

---

## 9. Disconnect

- Close the remote VS Code window when finished (frees Lean/Lake on `.114`).
- Power off the server only if needed — see [`server-setup-114.md`](server-setup-114.md) (credentials stay in a password manager / Keychain equivalent; not in markdown).
