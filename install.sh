#!/bin/bash
#
# Wayguard installer
#

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
WAYBAR_SCRIPTS_DIR="$HOME/.config/waybar/scripts"

echo "Installing Wayguard..."

# Create scripts directory if it doesn't exist
mkdir -p "$WAYBAR_SCRIPTS_DIR"

# Copy the script
cp "$SCRIPT_DIR/wayguard.sh" "$WAYBAR_SCRIPTS_DIR/"
chmod +x "$WAYBAR_SCRIPTS_DIR/wayguard.sh"

echo ""
echo "Installed to: $WAYBAR_SCRIPTS_DIR/wayguard.sh"
echo ""
echo "Next steps:"
echo "1. Add the module to your Waybar config (~/.config/waybar/config.jsonc):"
echo ""
echo '   "modules-right": ["custom/vpn", ...]'
echo ""
echo '   "custom/vpn": {'
echo '     "format": "{}",'
echo '     "exec": "~/.config/waybar/scripts/wayguard.sh",'
echo '     "return-type": "json",'
echo '     "interval": 5,'
echo '     "on-click": "~/.config/waybar/scripts/wayguard.sh --toggle",'
echo '     "tooltip": true'
echo '   }'
echo ""
echo "2. Add styling to your Waybar CSS (~/.config/waybar/style.css):"
echo ""
echo "   #custom-vpn { margin-left: 8px; margin-right: 22px; }"
echo "   #custom-vpn.connected { color: #c5d8c5; }"
echo "   #custom-vpn.disconnected { color: #f38ba8; opacity: 0.7; }"
echo ""
echo "3. Reload Waybar: killall -SIGUSR2 waybar"
echo ""
echo "Done!"
