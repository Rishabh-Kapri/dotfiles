#!/bin/bash

# Directory to store recordings
DIR="$HOME/Videos/Recordings"
mkdir -p "$DIR"

# Lock file to keep track of the process PID
PID_FILE="/tmp/gpu-screen-recorder.pid"

if [ -f "$PID_FILE" ]; then
  PID=$(cat "$PID_FILE")
  if kill -0 "$PID" 2>/dev/null; then
    # Send SIGINT (Ctrl+C) to stop recording cleanly and finalize the MP4 file
    kill -INT "$PID"

    # Wait a moment for it to clean up, then remove PID file
    sleep 1.5
    rm -f "$PID_FILE"

    notify-send "Screen Recorder" "Recording stopped and saved to ~/Videos/Recordings/" -i video-x-generic -a "Screen Recorder"
    exit 0
  else
    # Stale PID file, remove it
    rm -f "$PID_FILE"
  fi
fi

if [ "$1" = "region" ]; then
  # Get region from slurp
  GSR_REGION=$(slurp -f "%wx%h+%x+%y")
  if [ -z "$GSR_REGION" ]; then
    notify-send "Screen REcorder" "Recording cancelled (no region selected)" -i video-x-generic -a "Screen Recorder"
    exit 1
  fi
  TARGET_ARGS=(-w region -region "$GSR_REGION")
else
  # Default: record the whole screen
  MONITOR=$(hyprctl monitors -j | jq -r '.[] | select(.focused == true) | .name')
  TARGET_ARGS=(-w "$MONITOR")
fi

# Start recording
FILE="$DIR/Record_$(date +'%Y-%m-%d_%H-%M-%S').mp4"

MONITOR=$(hyprctl monitors -j | jq -r '.[] | select(.focused == true) | .name')

# Run in background: focused monitor, 60fps, default system audio, high quality
gpu-screen-recorder "${TARGET_ARGS[@]}" -f 60 -a default_output -o "$FILE" &
REC_PID=$!

# Don't claim to be recording if the recorder quit straight away
sleep 0.7
if ! kill -0 "$REC_PID" 2>/dev/null; then
  notify-send -u critical "Screen Recorder" "Recording failed to start" -a "Screen Recorder"
  exit 1
fi

# Notify user
notify-send "Screen Recorder" "Recording started..." -i video-x-generic -a "Screen Recorder"

# Save the PID of gpu-screen-recorder
echo "$REC_PID" >"$PID_FILE"
