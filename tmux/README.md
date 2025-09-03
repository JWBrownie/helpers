# 🌀 tmux Configuration

This repository contains a **portable, cross-platform `tmux` configuration** optimized for:

* **macOS (Apple Terminal / iTerm2)**
* **Linux distros**
* **WSL (Windows Subsystem for Linux)**

It provides consistent **keybindings, status bar, pane management, and copy-paste integration** across environments.

---

## 🚀 Features

* **Prefix:** `Ctrl-a` (instead of default `Ctrl-b`)
* **Splits:**

  * `|` → split vertically
  * `-` → split horizontally
* **Pane navigation:** `Alt + Arrow keys`
* **Resize panes:** `Shift + H / J / K / L` (vim-like, repeatable)
* **Window management:**

  * `prefix + r` → rename current window
  * `Ctrl-m` → move window (`from,to`)
* **Resize command:**

  * `prefix + R` → prompt resize (`-h N`, `-v N`)
* **Status bar:**

  * Left → session name
  * Right → `YYYY-MM-DD HH:MM:SS TZ`
* **Pane borders:** double-line vintage orange theme
* **Platform-aware clipboard integration:**

  * macOS → uses `pbcopy` / `reattach-to-user-namespace`
  * WSL → uses `clip.exe`
  * Linux → default terminal copy
* **Rendering tweaks:**

  * Faster redraws, reduced escape delays
  * Focus-based refresh enabled in supported terminals (iTerm2, WezTerm, etc.)

---

## 📦 Installation

1. Clone this repository into your home directory:

   ```bash
   git clone https://github.com/<your-username>/tmux-config.git ~/tmux-config
   ```

2. Symlink the configuration file:

   ```bash
   ln -s ~/tmux-config/.tmux.conf ~/.tmux.conf
   ```

3. Reload tmux (if already running):

   ```bash
   tmux source-file ~/.tmux.conf
   ```

---

## 🖥️ Platform Notes

* **macOS (Apple Terminal.app)**

  * No focus event hooks supported → refresh is manual (`prefix + r`).
  * Clipboard integration uses `pbcopy`.

* **macOS (iTerm2 / WezTerm / Kitty)**

  * Full focus support → screen auto-refreshes on desktop switch.
  * Clipboard integration uses `pbcopy`.

* **Linux**

  * Works out-of-the-box.
  * Clipboard may require terminal support (`xclip` / `wl-copy` can be integrated if needed).

* **WSL**

  * Clipboard integration wired to `clip.exe`.

---

## 🔧 Optional Extras

### Install TPM (Tmux Plugin Manager)

If you want to extend this config with plugins:

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Add this to the bottom of `.tmux.conf`:

```tmux
set -g @plugin 'tmux-plugins/tpm'
run '~/.tmux/plugins/tpm/tpm'
```

Reload tmux and press `prefix + I` to install plugins.

---

## ⌨️ Quick Reference

| Action            | Keybinding                          |    |
| ----------------- | ----------------------------------- | -- |
| Prefix key        | `Ctrl-a`                            |    |
| Split vertical    | \`                                  | \` |
| Split horizontal  | `-`                                 |    |
| Rename window     | `prefix + r`                        |    |
| Move window       | `Ctrl-m` (prompt)                   |    |
| Resize pane       | `Shift + H/J/K/L`                   |    |
| Manual refresh    | `prefix + r` (Apple\_Terminal only) |    |
| Copy to clipboard | Integrated (pbcopy / clip.exe)      |    |

