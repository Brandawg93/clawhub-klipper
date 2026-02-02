#!/bin/bash
# Klipper Webcam Snapshot Script
# Usage: ./snapshot.sh [host] [port] [output_path]

HOST="${1:-localhost}"
PORT="${2:-7125}"
OUT="${3:-/tmp/klipper_snap.jpg}"
URL="http://$HOST:$PORT/webcam/?action=snapshot"

# Download snapshot
curl -s -o "$OUT" "$URL"

if [ $? -eq 0 ]; then
    echo "Snapshot saved to: $OUT"
else
    echo "Error: Could not fetch snapshot from $URL"
    exit 1
fi
