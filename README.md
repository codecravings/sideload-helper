# 📱 sideload-helper

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Shell](https://img.shields.io/badge/shell-bash-4eaa25.svg)](https://www.gnu.org/software/bash/)
[![Platform](https://img.shields.io/badge/platform-Linux-blue.svg)](#)

> Pull an `.ipa` from a remote machine (macOS VM, build server, your friend's laptop) and hand it to [**iloader**](https://github.com/nab138/iloader) for sideloading to an iPhone — in one click.

A tiny zenity GUI on top of `scp` + `libimobiledevice` + `iloader`. Built for the niche workflow of *"my iOS builds happen on a remote/VM macOS box, but I want to sideload from Linux."*

---

## 📑 Contents

- [What it does](#-what-it-does)
- [Requirements](#-requirements)
- [Install](#%EF%B8%8F-install)
- [Usage](#-usage)
- [Uninstall](#-uninstall)
- [Troubleshooting](#-troubleshooting)
- [Files this puts on your system](#-files-this-puts-on-your-system)
- [License](#-license)

## ✨ What it does

- 📥 SCPs the latest IPA from your build machine to your local box
- 🔌 Verifies your iPhone is plugged in, paired, and visible via `usbmuxd`
- 📋 Copies the local IPA path to your clipboard (Wayland or X11)
- 🚀 Launches iloader so you can import and install
- 💾 Remembers your settings — first run is a wizard, every run after is one click
- 🔐 Sets up SSH key auth on first run so you don't type the VM password every time

## 🧰 Requirements

- Linux with **zenity**, **libimobiledevice**, **usbmuxd**, **openssh**
- [iloader](https://github.com/nab138/iloader/releases) AppImage (or any executable named `iloader` in `$PATH`)
- A reachable SSH host with your IPA on it

## ⬇️ Install

```sh
git clone https://github.com/codecravings/sideload-helper.git
cd sideload-helper
./install.sh
```

Installs the script to `~/.local/bin/sideload-helper` and registers a `.desktop` launcher.

To pick a different prefix:

```sh
PREFIX=/usr/local ./install.sh
```

## 🚀 Usage

1. Search **Sideload Helper** in your app menu, or run `sideload-helper` in a terminal.
2. Fill in:
   - **App name** — used to name the local copy (e.g. `Loopify` → `~/Loopify-unsigned.ipa`)
   - **Remote IPA path** — absolute path on the SSH host
   - **SSH spec** — `user@host:port` (port defaults to `22`)
3. First run only: it asks the password once and copies your key over. Done.
4. Watch the progress bar, confirm the device summary, hit **Launch iloader**.
5. In iloader: paste the IPA path into **Import IPA**, sign in with Apple ID, install.

## 🧹 Uninstall

```sh
./uninstall.sh
```

Your saved defaults at `~/.config/sideload-helper.conf` are kept. Delete manually if you want.

## 🐞 Troubleshooting

- **`No iDevice detected`** — plug in, unlock the phone, tap *Trust* when iOS prompts.
- **`usbmuxd not found`** — install it via your package manager. The udev rule auto-starts it when an Apple device is plugged in, but if you installed it *after* plugging in, unplug and replug.
- **iloader segfaults / crashes** — make sure you're on the latest release. Some older builds had libplist incompatibilities on rolling distros.
- **App installs but won't launch** — iOS 16+ needs **Developer Mode**. Settings → Privacy & Security → Developer Mode → toggle on → reboot.
- **First run keeps asking for password** — make sure `ssh-copy-id` actually succeeded in the spawned terminal. Run it manually: `ssh-copy-id -p PORT user@host`.

## 📂 Files this puts on your system

| Path | Purpose |
|------|---------|
| `~/.local/bin/sideload-helper` | The script |
| `~/.local/share/applications/sideload-helper.desktop` | App menu launcher |
| `~/.config/sideload-helper.conf` | Your saved defaults (created on first successful run) |

## 📜 License

MIT
