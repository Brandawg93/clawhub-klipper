#!/bin/bash
# Klipper Emergency Stop Script
# Usage: ./emergency_stop.sh [host] [port]
# ⚠️ CAUTION: This will immediately stop all printer motion and heat.

HOST="${1:-localhost}"
PORT="${2:-7125}"
URL="http://$HOST:$PORT/printer/emergency_stop"

echo "⚠️ SENDING EMERGENCY STOP TO $HOST:$PORT..."

# Use POST for safety
RESPONSE=$(curl -s -X POST --max-time 5 "$URL")

if [ $? -eq 0 ]; then
    echo "🛑 Emergency Stop Sent. Check printer state."
else
    echo "❌ Error: Failed to send Emergency Stop to $URL"
    exit 1
fi
