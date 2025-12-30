# 🌌 Arch Linux - Tokyo Night Rice

![Badge](https://img.shields.io/badge/Distro-Arch%20Linux-1793d1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Badge](https://img.shields.io/badge/WM-i3wm-gaps-white?style=for-the-badge)
![Badge](https://img.shields.io/badge/Theme-Tokyo%20Night%20Storm-7aa2f7?style=for-the-badge)

A personalized, keyboard-centric workspace built on Arch Linux using i3-wm. The design philosophy focuses on the **Tokyo Night Storm** color palette, featuring transparency, blur effects, and a highly configured Neovim environment.

> **Note:** Don't forget to include a screenshot of your desktop here! (`screenshots/desktop.png`)

## 🖼️ Gallery

![Desktop Screenshot](screenshots/placeholder.png)
*(Replace this line with your actual screenshot path)*

## 🛠️ Components

| Component | Application | Notes |
|-----------|-------------|-------|
| **OS** | Arch Linux | Minimal install |
| **WM** | i3-wm | Gaps: Inner 5px, Outer 2px |
| **Terminal** | Alacritty | 85% Opacity |
| **Shell** | Bash | With Fastfetch |
| **Bar** | Polybar | Custom modules & Nerd Fonts |
| **Launcher** | Rofi | Custom theme matched to Tokyo Night |
| **Compositor** | Picom | GLX backend with blur enabled |
| **Editor** | Neovim | Lazy.nvim, LSP, NvimTree, CMP |
| **Music** | ncspot | TUI Client for Spotify |
| **Notify** | Dunst | Minimalist notifications |

## 🎨 Theme & Colors

The system is strictly consistent with the **Tokyo Night Storm** palette.

* **Background:** `#24283b`
* **Foreground:** `#c0caf5`
* **Accent/Focus:** `#7aa2f7`
* **Alert/Error:** `#f7768e`

## ⌨️ Keybindings (Cheat Sheet)

### Window Manager (i3)
* `Super + Enter`: Open Terminal (Alacritty)
* `Super + o`: Open App Launcher (Rofi)
* `Super + Shift + q`: Close window
* `Super + Shift + s`: Screenshot (to clipboard)
* `Super + Shift + r`: Reload i3 configuration

### Editor (Neovim)
* `Ctrl + n`: Toggle File Explorer (NvimTree)
* `Ctrl + Space`: Trigger Autocomplete (LSP)
* `gd`: Go to definition
* `K`: Hover documentation

### Music (ncspot)
* `Shift + f`: Search
* `[` / `]`: Switch tabs

## 📂 File Structure

Recommended mapping for these dotfiles:

```text
~/.config/
├── i3/
│   └── config          # Window rules & keybindings
├── alacritty/
│   └── alacritty.toml  # Terminal appearance
├── nvim/
│   ├── init.lua        # Main editor config
│   └── ...             # Lua modules
├── polybar/
│   ├── config.ini      # Bar modules
│   └── launch.sh       # Startup script
├── rofi/
│   └── config.rasi     # Launcher theme
├── picom/
│   └── picom.conf      # Transparency rules
└── ncspot/
    └── config.toml     # Music player config
