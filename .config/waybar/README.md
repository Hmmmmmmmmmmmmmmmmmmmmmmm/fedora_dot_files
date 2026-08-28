# Multi-Waybar Preset System

## Overview
Swap between 4 complete Waybar configurations using `Super+Ctrl+W`.
Each preset has its own `config.jsonc` + `style.css` (and scripts if needed).

## Presets

| Preset | Source | Style | Position |
|--------|--------|-------|----------|
| **minimal** | Your original config | Catppuccin Mocha top bar | Top |
| **mocha-power** (default) | Jan-Aarela/dotfiles | Dark diagonal-separator bar, NVIDIA-aware | Top |
| **mechabar** | sejjy/mechabar (839 stars) | Modular mecha-themed, center-heavy | Top |
| **nixos-sunny** | sunworms/nixos-files | Clean bordered bottom bar | Bottom |

## Usage

### Switch presets
- **Keybind:** `Super + Ctrl + W`
- Notification appears with preset name
- Apply with: `pkill waybar && waybar &`

### Change default
```bash
~/.config/waybar/waybar-set-default.sh <preset-name>
```
Then restart Waybar.

### Add a new preset
1. Create `~/.config/waybar/presets/<name>/` with `config.jsonc` + `style.css`
2. Add `<name>` to `~/.config/waybar/presets-order.txt`
3. Run `waybar-set-default.sh <name>` or cycle to it

## Adaptations Made

### Mocha-Power
- Removed: second battery indicator bar (desktop PC)
- Removed: battery module, headsetbattery module, cava module
- Removed: `aplay ~/.config/sounds/interact.wav` references
- Changed: script paths to `presets/mocha-power/scripts/`
- Changed: weather location to generic

### Mechabar
- Changed: `kitty -e` -> `foot -e` in all scripts (terminal decision: Foot kept over Kitty because your 17-theme Foot system is deeply integrated)
- Changed: `checkupdates`/`pacman` -> `dnf check-update` in update script (Fedora)
- Kept: modular structure with module/*.jsonc includes
- Kept: all original scripts (bluetooth, network, power, volume, backlight) - adapted paths

### NixOS-Sunny
- Changed: `niri/workspaces` -> `hyprland/workspaces`
- Changed: `niri/window` -> `hyprland/window`
- Changed: `wireplumber` -> `pulseaudio` (both sink and source)
- Added: `colors.css` with Catppuccin Mocha palette
- Changed: terminal commands from `kitty` -> `foot`

## Dependencies by Preset

All presets assume you have: waybar, foot, hyprland, rofi

### Minimal
- None extra

### Mocha-Power
- `nvidia-smi` (part of NVIDIA driver)
- `brightnessctl` - `sudo dnf install brightnessctl`
- `wttrbar` (weather) - `pip install wttrbar`
- `iwgtk` (wifi ui)

### Mechabar
- `bluez-utils` - `sudo dnf install bluez bluez-tools`
- `brightnessctl` - `sudo dnf install brightnessctl`
- `fzf` - `sudo dnf install fzf`
- `NetworkManager` - should already have (Fedora default)

### NixOS-Sunny
- `foot` - should already have
- `btop` (optional, for on-click on cpu/memory) - `sudo dnf install btop`

## Terminal Decision: Foot > Kitty
Foot was kept over Kitty because:
- The existing theme system (17 terminal themes, cycle script, per-terminal picker, OSC escape codes) is built entirely around Foot
- Foot is lighter and strictly Wayland-native
- All mechabar `kitty -e` commands were adapted to `foot -e`

## Restoring Original Setup
```bash
# Full restore (from backup)
rm ~/.config/waybar/config.jsonc ~/.config/waybar/style.css
cp ~/.config/waybar.bak.<timestamp>/config.jsonc ~/.config/waybar/
cp ~/.config/waybar.bak.<timestamp>/style.css ~/.config/waybar/

# Or just switch to minimal preset
~/.config/waybar/waybar-set-default.sh minimal
pkill waybar && waybar &
```
