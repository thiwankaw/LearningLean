# Lab hosts — OS, kernel & hardware comparison

Compared on **2026-12-18** via SSH as `thiwanka`.

---

## OS & kernel

| | **10.10.10.97** | **10.10.10.114** |
|--|-----------------|------------------|
| **SSH user** | `thiwanka` | `thiwanka` |
| **Hostname** | `thiwanka` | `thiwanka` |
| **OS** | Ubuntu **24.04.5 LTS** (Noble Numbat) | Ubuntu **24.04.5 LTS** (Noble Numbat) |
| **VERSION_ID** | `24.04` | `24.04` |
| **Kernel** | `6.8.0-155-generic` | `6.8.0-155-generic` |
| **Kernel build** | `#155-Ubuntu SMP PREEMPT_DYNAMIC` (Wed Dec 2 2026) | `#155-Ubuntu SMP PREEMPT_DYNAMIC` (Wed Dec 2 2026) |
| **Architecture** | `x86_64` | `x86_64` |
| **Machine ID** | `b4486fdb5ed340e5ac7d655853a732e6` | `1a6737ec75864676b4ddf6f6f7849a7e` |

**OS/kernel verdict:** same Ubuntu point release and same kernel package/build on both hosts.

---

## Debian / Ubuntu packages

Compared on **2026-12-18** with `dpkg-query -W` (installed package **names** only).

| | **10.10.10.97** | **10.10.10.114** |
|--|-----------------|------------------|
| **Installed packages (`ii`)** | **698** | **698** |
| **Set difference** | — | **none** (identical package name sets) |
| **Meta packages** | `ubuntu-minimal`, `ubuntu-server`, `ubuntu-standard` (1.539.2) | same |

```bash
# how counted / compared
dpkg -l | grep -c '^ii'
dpkg-query -W -f='${Package}\n' | sort > /tmp/pkgs-$HOST.txt
comm -23 pkgs-97.txt pkgs-114.txt   # only on 97
comm -13 pkgs-97.txt pkgs-114.txt   # only on 114
```

### Critical missing on 114?

**No.** Relative to `.97`, `.114` is not missing any Debian packages — the sets match.

Lean day-to-day deps that matter (`curl`, `git`, `ca-certificates`, `xz-utils`, `python3`, `rsync`, `openssh-server`) are present on **both**. Lean/elan themselves are user installs under `~/.elan`, not apt packages.

**Same gap on both hosts (not 114-specific):** no apt `build-essential` / `gcc` / `g++` / `make` / `unzip`. Not required for normal Lean 4 + Lake + Mathlib via elan; install only if you need native C builds or unzipping archives outside Lake.

---

## CPU

| | **10.10.10.97** | **10.10.10.114** |
|--|-----------------|------------------|
| **Model** | Intel(R) **N150** | Intel(R) **Celeron(R) J1900** @ 1.99 GHz |
| **Vendor** | GenuineIntel | GenuineIntel |
| **CPUs (logical)** | 4 | 4 |
| **Cores / socket** | 4 | 4 |
| **Threads / core** | 1 | 1 |
| **Sockets** | 1 | 1 |
| **CPU max MHz** | 3600 | ~2416 |
| **CPU min MHz** | 700 | ~1333 |

`.97` is a newer low-power Intel N150; `.114` is an older Bay Trail–class Celeron J1900 (weaker for heavy Lean/Mathlib work).

---

## Memory & swap

| | **10.10.10.97** | **10.10.10.114** |
|--|-----------------|------------------|
| **RAM (total)** | **~7.5 GiB** (`MemTotal` ≈ 7682 MiB) | **~3.7 GiB** (`MemTotal` ≈ 3789 MiB) |
| **Swap** | **4.0 GiB** (`/swap.img`) | **~3.7 GiB** (`/swap.img`) |

`.97` has roughly **2× the RAM** of `.114`. Mathlib cache / large Lake builds are safer on `.97`.

---

## Storage

| | **10.10.10.97** | **10.10.10.114** |
|--|-----------------|------------------|
| **Disk device** | `nvme0n1` (~119.2 G) | `sda` (~59.6 G) |
| **Disk model** | Neo Forza NSP045P3428-H06S200 (NVMe) | KINGSTON RBUSC18 |
| **Root LV (`/`)** | ~**115 G** total, ~26 G used / ~83 G free (~24%) | ~**28 G** total, ~9.5 G used / ~17 G free (~37%) |
| **Layout** | EFI + `/boot` + LVM `ubuntu-vg/ubuntu-lv` on `/` | Same pattern (EFI + `/boot` + LVM); root LV smaller than full disk |

---

## Platform / firmware

| | **10.10.10.97** | **10.10.10.114** |
|--|-----------------|------------------|
| **Chassis** (hostnamectl) | desktop | handset |
| **Hardware vendor** | BIOSTAR Group | CAKE Corporation |
| **Hardware model** | PE27 | POS V3 |
| **Firmware** | 5.27 | D36MVT33(D36M-389) X64 |
| **Firmware date** | 2026-06-24 | 2018-09-27 |

---

## Overall verdict

| Area | Match? | Notes |
|------|--------|--------|
| OS / kernel | **Yes** | Both Ubuntu 24.04.5 + `6.8.0-155-generic` |
| CPU | **No** | N150 (newer) vs Celeron J1900 (older/slower) |
| RAM | **No** | ~7.5 GiB vs ~3.7 GiB |
| Disk | **No** | ~119 G NVMe / ~115 G root vs ~60 G Kingston / ~28 G root |
| Role fit | — | **Day-to-day primary: host 114** now at **`192.168.1.193`** on Starlink (formerly `10.10.10.114`; see [`lab-primary-host.md`](lab-primary-host.md)). **`.97`** has more RAM/CPU — better for heavy Mathlib when it is back |

---

## How this was collected

On each host:

```bash
cat /etc/os-release
uname -a
hostnamectl
lscpu
grep -m1 'model name' /proc/cpuinfo
free -h
awk '/MemTotal|SwapTotal/ {print}' /proc/meminfo
df -h /
lsblk -o NAME,SIZE,TYPE,MOUNTPOINT,MODEL
```

---

## Related

- Primary host preference: [`lab-primary-host.md`](lab-primary-host.md) (**`192.168.1.193`** day-to-day; sync to **.97** later)
- Host 114 setup (current IP `192.168.1.193`): [`server-setup-114.md`](server-setup-114.md)
- Host `10.10.10.97` setup: [`server-setup-97.md`](server-setup-97.md)
- VS Code remote (`.114`): [`vscode-remote-lean-114.md`](vscode-remote-lean-114.md)
- VS Code remote (`.97`): [`vscode-remote-lean-97.md`](vscode-remote-lean-97.md)

## Sudo / Keychain

Same `thiwanka` sudo password on both hosts. Stored in macOS Keychain as `lean-lab-10.10.10.97-sudo` and `lean-lab-10.10.10.114-sudo` (not in markdown).
