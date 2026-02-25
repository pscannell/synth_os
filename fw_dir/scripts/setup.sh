#!/bin/sh
sudo systemctl stop serial-getty@ttymxc0.service
sudo dmesg -n 1

# Prefer Fe-Pi Audio when present; fallback to card 0.
CARD="$(awk '/Fe-Pi Audio/{print $1; exit}' /proc/asound/cards)"
if [ -z "$CARD" ]; then
    CARD=0
fi

amixer -c "$CARD" set PCM 192-
amixer -c "$CARD" set PCM 170+
amixer -c "$CARD" set Headphone 127-
amixer -c "$CARD" set Headphone 127+
amixer -c "$CARD" set 'Capture Mux' 'LINE_IN'
