#!/bin/bash

choice=$(printf "About This Linux\nApplications\nSettings\nPower Menu\nLock\nLogout\nShutdown\nReboot" | rofi -dmenu -i -p "Menu")

case "$choice" in
    "About This Linux")
        konsole --hold --new-tab -p tabtitle="About This Linux" -e fastfetch
        ;;
    "Applications")
        rofi -show drun
        ;;
    "Settings")
        xdg-open ~/.config
        ;;
    "Power Menu")
        wlogout
        ;;
    "Lock")
        hyprlock
        ;;
    "Logout")
        hyprctl dispatch exit
        ;;
    "Shutdown")
        systemctl poweroff
        ;;
    "Reboot")
        systemctl reboot
        ;;
esac
