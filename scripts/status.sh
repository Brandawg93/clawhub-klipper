#!/bin/bash
# Klipper Status Script
# Usage: ./status.sh [host] [port]

HOST="${1:-localhost}"
PORT="${2:-7125}"
URL="http://$HOST:$PORT/printer/objects/query?print_stats&extruder=temperature,target&heater_bed=temperature,target&display_status=progress&webhooks"

# Fetch with timeout
RESPONSE=$(curl -s --max-time 5 "$URL")

if [ -z "$RESPONSE" ]; then
    echo "❌ Error: Could not connect to Klipper at $HOST:$PORT"
    exit 1
fi

# We use a tiny python one-liner to parse JSON safely without requiring jq
echo "$RESPONSE" | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    if 'error' in data:
        print(f'❌ Klipper Error: {data[\"error\"].get(\"message\", \"Unknown error\")}')
        sys.exit(1)

    res = data.get('result', {}).get('status', {})
    
    webhooks = res.get('webhooks', {})
    stats = res.get('print_stats', {})
    state = stats.get('state', 'unknown')
    filename = stats.get('filename', 'None')
    
    ready_state = webhooks.get('state', 'unknown')
    ready_msg = webhooks.get('state_message', '')

    extruder = res.get('extruder', {})
    bed = res.get('heater_bed', {})
    display = res.get('display_status', {})
    
    # Icons
    state_icon = '🟢' if state == 'printing' else '🟡' if state == 'paused' else '⚪'
    if ready_state != 'ready':
        state_icon = '🔴'

    print(f'{state_icon} Printer: {ready_state.upper()}')
    if ready_msg and ready_state != 'ready':
        print(f'   Message: {ready_msg}')
    print(f'   State:   {state.upper()}')
    
    if filename != 'None' and filename != '':
        print(f'📄 File:    {filename}')
    
    print(f'🌡️ Nozzle:  {extruder.get(\"temperature\", 0):.1f}°C / {extruder.get(\"target\", 0):.1f}°C')
    print(f'🔥 Bed:     {bed.get(\"temperature\", 0):.1f}°C / {bed.get(\"target\", 0):.1f}°C')
    
    if state == 'printing':
        progress = display.get('progress', 0) * 100
        print(f'📊 Progress: {progress:.1f}%')

except Exception as e:
    print(f'❌ Error parsing Klipper JSON: {e}')
    sys.exit(1)
"
