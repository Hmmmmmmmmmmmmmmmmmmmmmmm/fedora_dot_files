#!/usr/bin/env bash
#
# Cycle through Waybar presets
# Updates symlinks for config and rewrites style.css with an @import

set -e

CONFIG_DIR="$HOME/.config/waybar"
PRESETS_DIR="$CONFIG_DIR/presets"
ORDER_FILE="$CONFIG_DIR/presets-order.txt"

if [ ! -f "$ORDER_FILE" ]; then
  notify-send -u critical "Waybar Switcher" "presets-order.txt not found!"
  exit 1
fi

mapfile -t ORDER < "$ORDER_FILE"

if [ ${#ORDER[@]} -eq 0 ]; then
  notify-send -u critical "Waybar Switcher" "No presets listed in presets-order.txt!"
  exit 1
fi

# Detect current preset from config symlink
CURRENT=""
if [ -L "$CONFIG_DIR/config.jsonc" ]; then
  TARGET=$(readlink "$CONFIG_DIR/config.jsonc")
  CURRENT=$(basename "$(dirname "$TARGET")")
fi

# Find next preset
NEXT=""
for i in "${!ORDER[@]}"; do
  if [ "${ORDER[$i]}" = "$CURRENT" ]; then
    NEXT_INDEX=$(( (i + 1) % ${#ORDER[@]} ))
    NEXT="${ORDER[$NEXT_INDEX]}"
    break
  fi
done

if [ -z "$NEXT" ]; then
  NEXT="${ORDER[0]}"
fi

PRESET_DIR="$PRESETS_DIR/$NEXT"

if [ ! -d "$PRESET_DIR" ]; then
  notify-send -u critical "Waybar Switcher" "Preset '$NEXT' not found at $PRESET_DIR!"
  exit 1
fi

# Update config symlink
rm -f "$CONFIG_DIR/config.jsonc"
ln -s "$PRESET_DIR/config.jsonc" "$CONFIG_DIR/config.jsonc"

# Rewrite style.css with @import to the preset
PRESET_CSS="$PRESET_DIR/style.css"
if [ -f "$PRESET_CSS" ]; then
  cat > "$CONFIG_DIR/style.css" << EOF
@import "${PRESET_CSS}";
EOF
fi

PRESET_NAME=$(echo "$NEXT" | tr '[:lower:]' '[:upper:]')
notify-send -t 5000 "Waybar: $PRESET_NAME" \
  "Switched to $NEXT preset"
killall -SIGUSR2 waybar 2>/dev/null || { systemctl --user restart waybar.service 2>/dev/null || nohup waybar >/dev/null 2>&1 & }
