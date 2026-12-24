#!/bin/bash
# Run by Noctalia after a clipboard-only screenshot (PNG arrives on stdin).
# Working files stay in RAM ($XDG_RUNTIME_DIR), never on disk.
DIR="${XDG_RUNTIME_DIR:?}/screenshot-notify"
mkdir -p -m 700 "$DIR"
SHOT=$(mktemp "$DIR/shot.XXXXXX")
trap 'rm -f "$SHOT"' EXIT
cat >"$SHOT"

# Confirm the clipboard really holds this screenshot
for _ in 1 2 3 4 5; do
  if timeout 2 wl-paste -t image/png 2>/dev/null | cmp -s - "$SHOT"; then
    magick "png:$SHOT" -thumbnail 256x256 "png:$DIR/thumb.png" 2>/dev/null
    notify-send -a "Screenshot" -i "$DIR/thumb.png" "Screenshot copied" "Ready to paste (not saved to disk)"
    exit 0
  fi
  sleep 0.2
done
notify-send -a "Screenshot" -u critical "Screenshot not copied" "The clipboard didn't accept the image"
exit 1
