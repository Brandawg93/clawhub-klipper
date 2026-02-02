---
name: klipper
description: Monitor Klipper/Moonraker 3D printers. Check status, temperatures, and print progress.
---

# Klipper

Use this skill to check the status of a Klipper-based 3D printer (Voron, Ender, Bambu w/ X1Plus, etc.) via the Moonraker API.

## Configuration

The scripts default to `localhost:7125`. To use a specific printer, pass the IP and Port as arguments.

## Commands

### Check Status

Use the `status.sh` script to get a snapshot of the printer's state.

```bash
# Default
./skills/klipper/scripts/status.sh

# Custom Host/Port
./skills/klipper/scripts/status.sh 192.168.1.50 7125
```

**Output Interpretation:**
- **State:** `printing`, `paused`, `standby`, `complete`, `error`.
- **Temperatures:** Current / Target.
- **Progress:** % complete (only shown when printing).

## Troubleshooting

- **Connection Refused:** Check if the IP is correct and the Moonraker port (default 7125) is exposed.
### Webcam Snapshot

Capture a still image from the printer's webcam.

```bash
# Default
./skills/klipper/scripts/snapshot.sh 192.168.1.184 8889 /tmp/snap.jpg
```

Then use the `message` tool to send `/tmp/snap.jpg` to the user.
