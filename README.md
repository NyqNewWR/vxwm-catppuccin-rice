# Catppuccin Mocha · vxwm Rice (FreeBSD & Linux)

A minimal, sharp-cornered **Catppuccin Mocha** desktop rice built around [`vxwm`](https://codeberg.org), designed to work out of the box on **FreeBSD** and **Linux** (Arch, Debian/Ubuntu, Fedora, Void).

> **Note:** Display manager (`ly`) configs are intentionally excluded so you can use any display manager or `startx`.

![Preview](./preview.png)

## Components

| Role | Software | Theme / Style |
| :--- | :--- | :--- |
| **Window Manager** | `vxwm` | Catppuccin Mocha (`#b4befe` active border, hidden built-in bar) |
| **Bottom Dock** | `polybar` | Flush centered dock (`42%` width, auto-detects FreeBSD / Linux) |
| **Terminal** | `Alacritty` | Catppuccin Mocha (`0.72` opacity, `JetBrainsMono Nerd Font`) |
| **Launcher** | `rofi` | Compact dynamic list with `Breeze-Dark` icons |
| **Compositor** | `picom` | Sharp `0px` corners + blur |
| **Prompt** | `starship` | Minimal prompt |

## Keybinds (`Super` = Mod4)

| Shortcut | Action |
| :--- | :--- |
| `Super + Enter` | Open Alacritty |
| `Super + d` | Open Rofi (`APPS` / `CMD` / `WIN`) |
| `Super + r` | Toggle silent 1080p screen recording (`~/Videos`) |
| `Super + t` | Tile layout |
| `Super + f` | Floating layout |
| `Super + m` | Monocle layout |
| `Super + j / k` | Focus next / previous window |
| `Super + h / l` | Resize master window |
| `Super + - / =` | Decrease / increase window gaps |
| `Super + 1..9` | Switch workspace |
| `Super + Shift + 1..9` | Move window to workspace |
| `Super + Shift + q` | Quit `vxwm` |

## Installation

```sh
git clone https://github.com/NyqNewWR/vxwm-catppuccin-rice.git
cd vxwm-catppuccin-rice
./install.sh
```

### Applying `vxwm` Config
Copy `vxwm/config.h` and `vxwm/modules.h` into your `vxwm` source directory and rebuild:
```sh
cp vxwm/config.h vxwm/modules.h /path/to/vxwm/
cd /path/to/vxwm
sudo make clean install # use 'doas make clean install' on FreeBSD
```
