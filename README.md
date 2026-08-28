# Fedora Dot Files

A portable copy of my **Fedora Linux ricing** (desktop customization) configuration.
These are plain copies of the originals — the source files in your home directory
were **not** modified or touched.

> Source system: Fedora Linux with a **Hyprland** (Wayland) rice.

---

## What this contains

| Path | What it is |
|------|------------|
| `.bashrc`, `.bash_profile`, `.bash_logout` | Shell startup files (prompt, aliases, env). |
| `.config/` | All the desktop / app configs (see breakdown below). |
| `.themes/` | Graphite GTK themes (light/dark, hdpi variants). |
| `.ncmpcpp/` | ncmpcpp music player config. |
| `.local/bin/` | Custom helper scripts (e.g. `brightness-up` / `brightness-down`) used by keybindings. |

### `.config/` contents
- `hypr/` — Hyprland compositor config (workspaces, keybinds, window rules).
- `waybar/` — Top status bar.
- `eww/` — Widgets/dashboard.
- `rofi/` — Application launcher / menus.
- `dunst/` — Notification daemon.
- `foot/` — Terminal emulator config.
- `conky/` — Desktop system monitor overlay.
- `starship.toml` — Shell prompt theme.
- `btop/`, `htop/` — System monitor configs.
- `gtk-3.0/`, `gtk-4.0/`, `qt6ct/` — GTK/Qt theming (matches the Graphite theme).
- `mpd/`, `ncmpcpp/` — Music player daemon + client.
- `autostart/`, `systemd/` — Autostart entries / user services.

---

## What was **excluded** on purpose

To keep this shareable and safe, the following were **not** copied:
- Caches and runtime data: `.cache`, `.npm`, `.nv`, `.var`, `.ollama`, `.conda`, `.dotnet`, `.ipython`, and most of `.local` (was ~28 GB of app data).
- Private / credential stores: `.ssh` (private keys), `.config/mozilla`, `.config/evolution`, `.config/goa-1.0`, `.config/dconf`.
- Large app data: `.config/Code` (VS Code), `.config/opencode`, etc.
- `.gitconfig`, `.claude.json`, and other non-ricing personal files.

> ⚠️ Before publishing this anywhere public, review the files once more. Some
> configs can contain paths, hostnames, or tokens specific to your machine.

---

## How to install on any Linux

These configs target a **Hyprland + Wayland** environment. They will look best on
Fedora, but work on any distro that has the same packages installed.

### 1. Install the required packages
On Fedora (or adapt for your distro):

```bash
sudo dnf install hyprland waybar eww rofi dunst foot conky \
  starship btop htop ncmpcpp mpd qt6ct gtk-murrine-engine \
  networkmanager-dmenu grimblast  # adjust to taste
```

On Debian/Ubuntu use `apt`, on Arch use `pacman` / the AUR — package names are similar.

### 2. Copy the dot files into your home directory

From the folder that contains these files, run:

```bash
# from inside the "fedora dot files" directory
cp -r .bashrc .bash_profile .bash_logout ~/
cp -r .config   ~/
cp -r .themes   ~/
cp -r .ncmpcpp  ~/
cp -r .local    ~/
```

Or, to copy everything at once (hidden files included):

```bash
cp -rT . ~   # careful: merges into your $HOME, overwriting same-named files
```

> Tip: back up your existing config first:
> `cp -r ~/.config ~/config-backup`

### 3. Set permissions and apply the theme

```bash
chmod +x ~/.local/bin/*          # make helper scripts executable
gsettings set org.gnome.desktop.interface gtk-theme 'Graphite-Dark' 2>/dev/null || true
```

### 4. Log out and select **Hyprland** at your login screen (GDM/SDDM),
or start it from a TTY with:

```bash
Hyprland
```

Waybar, eww, dunst, and conky are launched automatically via the `autostart`
entries and Hyprland's exec rules.

---

## Notes
- Fonts and wallpapers are **not** included here (they live in `.local/share`,
  which was excluded as app data). Install your preferred fonts and set the
  wallpaper path inside `.config/hypr/`.
- Some keybindings reference scripts in `~/.local/bin`; keep that folder present.
- Tweak paths inside the configs (especially in `hypr/`, `eww/`, and `waybar/`)
  to match your own usernames / monitor setups.
