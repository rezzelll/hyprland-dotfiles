#!/usr/bin/env bash
# clock-media.sh
# Nampilin jam (12h + AM/PM), tapi kalau ada player yang lagi "Playing"
# (lewat playerctl/MPRIS), ganti jadi judul lagu + artist.

status=$(playerctl status 2>/dev/null)

if [ "$status" = "Playing" ]; then
  artist=$(playerctl metadata artist 2>/dev/null)
  title=$(playerctl metadata title 2>/dev/null)

  # potong biar gak kepanjangan di bar
  song="${artist} - ${title}"
  if [ ${#song} -gt 38 ]; then
    song="${song:0:35}..."
  fi
  text=" ${song}"

  printf '{"text":"%s","class":"playing","tooltip":"Klik buat play/pause"}\n' "$text"
else
  time=$(date "+%I:%M %p")
  printf '{"text":"%s","class":"clock","tooltip":"%s"}\n' "$time" "$(date '+%A, %d %B %Y')"
fi
