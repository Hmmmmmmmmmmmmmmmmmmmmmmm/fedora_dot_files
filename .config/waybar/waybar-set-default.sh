#!/usr/bin/env bash
#
# Set a specific Waybar preset as the default
# Usage: ./waybar-set-default.sh <preset-name>

set -e

CONFIG_DIR="$HOME/.config/waybar"
PRESETS_DIR="$CONFIG_DIR/presets"

if [ $# -ne 1 ]; then
  echo "Usage: $0 <preset-name>"
  echo ""
  echo "Available presets:"
  ls -1 "$PRESETS_DIR"
  exit 1
fi

NEXT="$1"
PRESET_DIR="$PRESETS_DIR/$NEXT"

if [ ! -d "$PRESET_DIR" ]; then
  echo "Error: Preset '$NEXT' not found at $PRESET_DIR"
  echo "Available presets:"
  ls -1 "$PRESETS_DIR"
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

echo "Default preset set to: $NEXT"
echo ""
notify-send -t 5000 "Waybar Default" "Set to $NEXT preset"
killall -SIGUSR2 waybar 2>/dev/null || { systemctl --user restart waybar.service 2>/dev/null || nohup waybar >/dev/null 2>&1 & }
