#!/bin/bash
# Klipper Resume Print Script
# Usage: ./resume.sh [host] [port] [--confirm]

HOST="localhost"
PORT="7125"
CONFIRM=false

for arg in "$@"; do
    case $arg in
        --confirm) CONFIRM=true ;;
        [0-9]*.[0-9]*.[0-9]*.[0-9]*|localhost|*.local) HOST=$arg ;;
        [0-9]*) PORT=$arg ;;
    esac
done

if [ "$CONFIRM" != "true" ]; then
    echo "⚠️ Warning: You are about to RESUME the current print."
    echo "To proceed, run: $0 $HOST $PORT --confirm"
    exit 0
fi

URL="http://$HOST:$PORT/printer/print/resume"

echo "▶️ Resuming print on $HOST:$PORT..."
RESPONSE=$(curl -s -X POST --max-time 5 "$URL")

if [ $? -eq 0 ]; then
    echo "✅ Resume command sent."
else
    echo "❌ Error: Failed to send resume command."
    exit 1
fi
