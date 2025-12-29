#!/bin/bash
#
# Wayguard uninstaller
#

WAYBAR_SCRIPTS_DIR="$HOME/.config/waybar/scripts"
SCRIPT_PATH="$WAYBAR_SCRIPTS_DIR/wayguard.sh"

echo "Uninstalling Wayguard..."

if [ -f "$SCRIPT_PATH" ]; then
    rm "$SCRIPT_PATH"
    echo "Removed: $SCRIPT_PATH"
else
    echo "Script not found at: $SCRIPT_PATH"
fi

echo ""
echo "Don't forget to:"
echo "1. Remove 'custom/vpn' from your Waybar config"
echo "2. Remove #custom-vpn styles from your Waybar CSS"
echo "3. Reload Waybar: killall -SIGUSR2 waybar"
echo ""
echo "Done!"
