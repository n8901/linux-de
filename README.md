# DWM Status Bar Setup

## Features
- Displays current weather (via wttr.in)
- Shows date and time
- Auto-updates every 60 seconds

## Usage

### Manual Start
```bash
~/desktop/linux-de/statusbar.sh &
```

### Auto-start with DWM
Add this line to your `~/.xinitrc` (before the line that starts dwm):
```bash
~/desktop/linux-de/statusbar.sh &
```

Example ~/.xinitrc:
```bash
# Start status bar
~/desktop/linux-de/statusbar.sh &

# Start dwm
exec dwm
```

### Customize Weather Location
Edit `statusbar.sh` and modify the weather line to use your city:
```bash
weather=$(curl -s "wttr.in/YourCity?format=%c+%t" 2>/dev/null)
```

### Stop the Status Bar
```bash
pkill -f statusbar.sh
```

## Current Status
The status bar is now running and should display in your dwm bar.
