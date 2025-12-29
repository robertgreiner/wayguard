#!/bin/bash
#
# Wayguard - WireGuard VPN status indicator for Waybar
# https://github.com/robertgreiner/wayguard
#

# Configuration
INTERFACE="${WAYGUARD_INTERFACE:-wg0}"

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --interface|-i)
            INTERFACE="$2"
            shift 2
            ;;
        --toggle|-t)
            TOGGLE=1
            shift
            ;;
        --help|-h)
            echo "Usage: wayguard.sh [OPTIONS]"
            echo ""
            echo "Options:"
            echo "  -i, --interface NAME   WireGuard interface (default: wg0)"
            echo "  -t, --toggle           Toggle VPN connection"
            echo "  -h, --help             Show this help"
            exit 0
            ;;
        *)
            shift
            ;;
    esac
done

# Check if interface is connected
is_connected() {
    if ip link show "$INTERFACE" &>/dev/null; then
        local state
        state=$(ip link show "$INTERFACE" | grep -o 'state [A-Z]*' | cut -d' ' -f2)
        # WireGuard interfaces show UNKNOWN when active (this is normal)
        [[ "$state" == "UNKNOWN" || "$state" == "UP" ]]
    else
        return 1
    fi
}

# Toggle VPN connection
toggle_vpn() {
    if is_connected; then
        sudo wg-quick down "$INTERFACE" 2>/dev/null
    else
        sudo wg-quick up "$INTERFACE" 2>/dev/null
    fi
}

# Handle toggle action
if [[ -n "$TOGGLE" ]]; then
    toggle_vpn
    # Small delay to let interface state change
    sleep 1
fi

# Output status for Waybar
if is_connected; then
    echo '{"text": "󰦝", "class": "connected", "tooltip": "VPN Connected ('"$INTERFACE"')"}'
else
    echo '{"text": "󰦞", "class": "disconnected", "tooltip": "VPN Disconnected"}'
fi
