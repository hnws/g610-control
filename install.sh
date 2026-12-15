#!/bin/sh
# Adds G610 Control to the application menu for the current user.
# The menu entry points at this checkout, so keep the folder. Only the tray icon is
# copied, into the user's icon theme, so that the panel can recolour it.
#   ./install.sh            install the menu entry and tray icon
#   ./install.sh --remove   remove them (and the start-at-login entry)
set -e
here=$(cd "$(dirname "$0")" && pwd)
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
entry="$apps/g610-control.desktop"
icon="${XDG_DATA_HOME:-$HOME/.local/share}/icons/hicolor/scalable/apps/g610-control-symbolic.svg"
autostart="${XDG_CONFIG_HOME:-$HOME/.config}/autostart/g610-control.desktop"

if [ "$1" = "--remove" ]; then
    rm -f "$entry" "$autostart" "$icon"
    echo "Removed the menu and start-at-login entries and the tray icon."
    exit 0
fi

mkdir -p "$apps" "$(dirname "$icon")"
cd "$here"
cp g610ctl/data/g610-control-symbolic.svg "$icon"
python3 -c 'from g610ctl import autostart; print(autostart.desktop_entry(), end="")' > "$entry"
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$apps" || true
echo "Installed $entry"
echo "G610 Control is now in your application menu."
