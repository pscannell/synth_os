#!/bin/sh

# Prefer Fe-Pi Audio when present; fallback to card 0.
CARD="$(awk '/Fe-Pi Audio/{print $1; exit}' /proc/asound/cards)"
if [ -z "$CARD" ]; then
    CARD=0
fi

jackd -R -P90 -p16 -t200 -d alsa -dhw:"$CARD" -p 128 -r 44100 -s -i2 -o2 & echo $! > /tmp/pids/jack.pid
