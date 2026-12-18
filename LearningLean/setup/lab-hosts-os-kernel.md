# Lab hosts — OS & kernel comparison

Compared on **2026-12-18** via SSH as `thiwanka`.

| | **10.10.10.97** | **10.10.10.114** |
|--|-----------------|------------------|
| **SSH user** | `thiwanka` | `thiwanka` |
| **Hostname** | `thiwanka` | `thiwanka` |
| **OS** | Ubuntu **24.04.5 LTS** (Noble Numbat) | Ubuntu **24.04.5 LTS** (Noble Numbat) |
| **VERSION_ID** | `24.04` | `24.04` |
| **Kernel** | `6.8.0-155-generic` | `6.8.0-155-generic` |
| **Kernel build** | `#155-Ubuntu SMP PREEMPT_DYNAMIC` (Wed Dec 2 2026) | `#155-Ubuntu SMP PREEMPT_DYNAMIC` (Wed Dec 2 2026) |
| **Architecture** | `x86_64` | `x86_64` |
| **Chassis** (hostnamectl) | desktop | handset |
| **Hardware vendor** | BIOSTAR Group | CAKE Corporation |
| **Hardware model** | PE27 | POS V3 |
| **Firmware** | 5.27 (2026-06-24) | D36MVT33(D36M-389) X64 (2018-09-27) |
| **Machine ID** | `b4486fdb5ed340e5ac7d655853a732e6` | `1a6737ec75864676b4ddf6f6f7849a7e` |

---

## Verdict

**OS and kernel match.** Both run the same Ubuntu point release and the same kernel package/build:

- OS: `Ubuntu 24.04.5 LTS` (`noble`)
- Kernel: `Linux 6.8.0-155-generic` (`#155-Ubuntu`)

They differ in **hardware / firmware** (BIOSTAR PE27 desktop vs CAKE POS V3), not in the reported OS or kernel version.

---

## How this was collected

On each host:

```bash
cat /etc/os-release
uname -a
uname -r
uname -m
hostnamectl
```

---

## Related

- Lean lab server notes: [`server-setup.md`](server-setup.md) (primarily `10.10.10.97`)
- Host `10.10.10.114` setup: [`server-setup-114.md`](server-setup-114.md)
- VS Code remote: [`vscode-remote-lean.md`](vscode-remote-lean.md)

## Sudo / Keychain
Same `thiwanka` sudo password on both hosts. Stored in macOS Keychain as `lean-lab-10.10.10.97-sudo` and `lean-lab-10.10.10.114-sudo` (not in markdown).

