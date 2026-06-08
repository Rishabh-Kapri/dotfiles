#!/bin/bash

# Directory to store screenshots
notify-send "Taking screenshot..."

DIR="$HOME/Pictures/Screenshots"
mkdir -p "$DIR"

# File name with timestamp
FILE="$DIR/Screenshot_$(date +'%Y-%m-%d_%H-%M-%S').png"

# Check screenshot type
if [ "$1" = "full" ]; then
  grim "$FILE"
else
  # Default is select region/window using slurp
  grim -g "$(slurp)" "$FILE"
fi

# If screenshot was captured successfully
if [ -f "$FILE" ]; then
  wl-copy <"$FILE"
  notify-send "Screenshot Captured" "Saved to ~/Pictures/Screenshots/ and copied to clipboard." -i "$FILE" -a "Screenshot"
fi
