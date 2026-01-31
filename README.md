# Linux Desktop Environment - DWM Setup

## v2-dev Branch - Enhanced System Status Bar

### Features
- **System Monitoring**: Real-time CPU, memory, disk, and network stats
- **Weather**: Current conditions for Zgornja Polskava, Slovenia
- **Crypto Prices**: BTC, ETH, and USDT in EUR/USD
- **EUR/USD Rate**: Live exchange rate
- **Date/Time**: Full date and time with seconds
- **Dmenu Integration**: Configured with custom theme

### Status Bar Information
The enhanced status bar displays:
- `CPU`: Current CPU usage percentage
- `MEM`: Used/Total memory (e.g., 4.2G/16G)
- `DISK`: Root partition usage (e.g., 50G/200G (25%))
- `NET`: Active network interface and IP address
- Weather conditions with temperature, wind, humidity
- Cryptocurrency prices
- EUR/USD exchange rate
- Current date and time

### Files
- `.xinitrc`: Desktop environment startup configuration
- `statusbar.sh`: Enhanced status bar script with system monitoring

### Usage

#### Installation
1. Copy `.xinitrc` to your home directory:
```bash
cp ~/desktop/linux-de/.xinitrc ~/.xinitrc
```

2. Make sure statusbar.sh is executable:
```bash
chmod +x ~/desktop/linux-de/statusbar.sh
```

3. Restart your X session or reload:
```bash
pkill dwm  # DWM will restart automatically if configured
```

#### Manual Start
```bash
~/desktop/linux-de/statusbar.sh &
```

#### Stop the Status Bar
```bash
pkill -f statusbar.sh
```

### Dmenu Configuration
Dmenu is pre-configured with:
- Font: monospace-10
- Background: Dark (#1a1a1a)
- Foreground: Light gray (#cccccc)
- Selected background: Blue (#005577)
- Selected foreground: White (#ffffff)

Use dmenu with MOD+P (typically Alt+P or Super+P in DWM).

### Customization

#### Change Weather Location
Edit `statusbar.sh` line 40:
```bash
local location="YourCity,Country"
```

#### Adjust Update Intervals
- System info (CPU, MEM, etc.): Updates every 2 seconds
- Weather: Updates every 30 minutes (cached)
- Crypto prices: Updates every 5 minutes (cached)

#### Modify Dmenu Colors
Edit `.xinitrc` and change the `DMENU_OPTS` variable.

## Dependencies
- `curl`: For weather and crypto data
- `bc`: For calculations
- `dmenu`: Application launcher
- `xsetroot`: For setting DWM status bar
- `redshift`: Blue light filter (optional)
