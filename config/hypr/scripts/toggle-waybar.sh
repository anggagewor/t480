#!/bin/bash

LOCKFILE="/tmp/waybar_toggle.lock"
if [ -e "$LOCKFILE" ]; then
    exit 0
fi
touch "$LOCKFILE"

sleep 1

killall waybar
while pgrep -u "$USER" -x waybar >/dev/null; do
    sleep 0.1
done

LID_STATE=$(cat /proc/acpi/button/lid/LID/state | awk '{print $2}')

if [ "$LID_STATE" = "closed" ]; then
    pidof hyprlock || hyprlock &
    hyprctl keyword monitor "eDP-1, disable"
    waybar -c ~/.config/waybar/config-external.json >/dev/null 2>&1 &
else
    hyprctl keyword monitor "eDP-1,1920x1080@60,0x1080,1"
    sleep 1
    waybar -c ~/.config/waybar/config-laptop.json >/dev/null 2>&1 &
fi

disown
rm "$LOCKFILE"
exit 0
