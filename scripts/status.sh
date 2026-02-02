#!/bin/bash
# Klipper Status Script
# Usage: ./status.sh [host] [port]

HOST="${1:-localhost}"
PORT="${2:-7125}"
URL="http://$HOST:$PORT/printer/objects/query?print_stats&extruder=temperature,target&heater_bed=temperature,target&display_status=progress"

# Fetch with timeout
RESPONSE=$(curl -s --max-time 5 "$URL")

if [ -z "$RESPONSE" ]; then
    echo "Error: Could not connect to Klipper at $HOST:$PORT"
    exit 1
fi

# We use a tiny python one-liner to parse JSON safely without requiring jq
# ensuring it works in minimal environments
echo "$RESPONSE" | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    res = data.get('result', {}).get('status', {})
    
    stats = res.get('print_stats', {})
    state = stats.get('state', 'unknown')
    filename = stats.get('filename', 'None')
    
    extruder = res.get('extruder', {})
    bed = res.get('heater_bed', {})
    display = res.get('display_status', {})
    
    # Icons
    state_icon = '🟢' if state == 'printing' else '🟡' if state == 'paused' else '⚪'
    
    print(f'{state_icon} State: {state.upper()}')
    print(f'📄 File:  {filename}')
    print(f'🌡️ Nozzle: {extruder.get(\"temperature\", 0):.1f}°C / {extruder.get(\"target\", 0):.1f}°C')
    print(f'🔥 Bed:    {bed.get(\"temperature\", 0):.1f}°C / {bed.get(\"target\", 0):.1f}°C')
    
    if state == 'printing':
        progress = display.get('progress', 0) * 100
        print(f'📊 Progress: {progress:.1f}%')

except Exception as e:
    print(f'Error parsing Klipper JSON: {e}')
    print(sys.stdin.read()) # Dump raw on error
"
