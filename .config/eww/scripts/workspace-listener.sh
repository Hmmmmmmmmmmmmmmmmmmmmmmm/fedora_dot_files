#!/usr/bin/env bash
# Listen to Hyprland workspace events and update EWW + Waybar

CONFIG_DIR="$HOME/.config/waybar"
PRESETS_DIR="$CONFIG_DIR/presets"

declare -A WS_PRESET
WS_PRESET[1]="mocha-power"
WS_PRESET[2]="minimal"
WS_PRESET[3]="mechabar"
WS_PRESET[4]="nixos-sunny"

socat -u UNIX-CONNECT:/tmp/hypr/"$HYPRLAND_INSTANCE_SIGNATURE"/.socket2.sock - |
  while read -r line; do
    case "$line" in
      workspace\>*)
        ws="${line#workspace>}"
        ws="${ws%%,*}"

        eww update current_workspace="$ws" 2>/dev/null || true

        preset="${WS_PRESET[$ws]:-mocha-power}"
        preset_dir="$PRESETS_DIR/$preset"

        if [ -d "$preset_dir" ]; then
          rm -f "$CONFIG_DIR/config.jsonc"
          ln -s "$preset_dir/config.jsonc" "$CONFIG_DIR/config.jsonc"

          if [ -f "$preset_dir/style.css" ]; then
            cat > "$CONFIG_DIR/style.css" <<-EOCSS
@import "${preset_dir}/style.css";
EOCSS
          fi

          killall -SIGUSR2 waybar 2>/dev/null || true
        fi
        ;;
    esac
  done
