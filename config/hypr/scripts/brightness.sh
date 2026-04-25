#!/bin/bash

# Ambil value brightness sekarang
brightness_pct=$(brightnessctl g | awk '{print int($1/255*100)}')

# Kirim ke Dunst dengan ID yang sama (biar gak spamming)
# -h int:value buat nampilin progress bar di Dunst
dunstify -a "system" -u low -h string:x-dunst-stack-tag:brightness -h int:value:"$brightness_pct" "Brightness: $brightness_pct%"
