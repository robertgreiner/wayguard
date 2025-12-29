# Wayguard

A simple WireGuard VPN status indicator for Waybar.

![Waybar with Wayguard](https://img.shields.io/badge/Waybar-VPN%20Indicator-blue)

## Features

- Shows VPN connection status in your Waybar
- Works with any WireGuard interface
- Minimal resource usage
- Click to connect/disconnect (optional)

## Requirements

- [Waybar](https://github.com/Alexays/Waybar)
- [WireGuard](https://www.wireguard.com/)
- A configured WireGuard interface (e.g., `wg0`)
- A [Nerd Font](https://www.nerdfonts.com/) for icons

## Installation

### Quick Install

```bash
git clone https://github.com/robertgreiner/wayguard.git
cd wayguard
./install.sh
```

Then add the module to your Waybar config and reload (see below).

### Manual Install

1. Copy the script to your Waybar scripts directory:

```bash
mkdir -p ~/.config/waybar/scripts
cp wayguard.sh ~/.config/waybar/scripts/
chmod +x ~/.config/waybar/scripts/wayguard.sh
```

2. Add the module to your Waybar config (`~/.config/waybar/config.jsonc`):

```jsonc
{
  "modules-right": [
    "custom/vpn",
    // ... your other modules
  ],

  "custom/vpn": {
    "format": "{}",
    "exec": "~/.config/waybar/scripts/wayguard.sh",
    "return-type": "json",
    "interval": 5,
    "on-click": "~/.config/waybar/scripts/wayguard.sh --toggle",
    "tooltip": true
  }
}
```

3. Add styling to your Waybar CSS (`~/.config/waybar/style.css`):

```css
#custom-vpn {
  margin-left: 8px;
  margin-right: 22px;
}

#custom-vpn.connected {
  color: #c5d8c5;
}

#custom-vpn.disconnected {
  color: #f38ba8;
  opacity: 0.7;
}
```

4. Reload Waybar:

```bash
killall -SIGUSR2 waybar
```

## Uninstall

```bash
./uninstall.sh
```

Then remove the `custom/vpn` module from your Waybar config and CSS.

## Configuration

By default, Wayguard monitors the `wg0` interface. To use a different interface:

```bash
# Set via environment variable
WAYGUARD_INTERFACE=wg1 ~/.config/waybar/scripts/wayguard.sh

# Or pass as argument
~/.config/waybar/scripts/wayguard.sh --interface wg1
```

In your Waybar config:

```jsonc
"custom/vpn": {
  "exec": "WAYGUARD_INTERFACE=wg1 ~/.config/waybar/scripts/wayguard.sh",
  // ...
}
```

## Icons

| Status | Icon | Description |
|--------|------|-------------|
| Connected | 󰦝 | Shield with checkmark |
| Disconnected | 󰦞 | Shield with X |

*Requires a [Nerd Font](https://www.nerdfonts.com/) to display correctly.*

## License

MIT
