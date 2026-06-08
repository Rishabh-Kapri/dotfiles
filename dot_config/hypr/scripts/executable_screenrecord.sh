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

# Start recording
FILE="$DIR/Record_$(date +'%Y-%m-%d_%H-%M-%S').mp4"

# Notify user
notify-send "Screen Recorder" "Recording started..." -i video-x-generic -a "Screen Recorder"

# Run in background: focused monitor, 60fps, default system audio, high quality
gpu-screen-recorder -w focused -f 60 -a default_output -o "$FILE" &

# Save the PID of gpu-screen-recorder
echo $! >"$PID_FILE"
