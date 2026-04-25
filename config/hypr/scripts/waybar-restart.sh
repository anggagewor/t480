#!/bin/bash

# Kasih tau user kalau lagi restart (Opsional, pake notify-send)
notify-send "Waybar" "Reloading configuration..." -i preferences-desktop-display

# Kill waybar yang lagi jalan
killall waybar

# Tunggu sampe bener-bener mati
while pgrep -u $USER -x waybar >/dev/null; do sleep 0.1; done

# Jalanin lagi pake config laptop lo
# Pakai '&' di akhir biar script-nya nggak nyangkut (background process)
waybar -c ~/.config/waybar/config-laptop.json > /dev/null 2>&1 &

# Kasih tau kalau udah beres
notify-send "Waybar" "Reload complete! 🚀" -i preferences-desktop-display
