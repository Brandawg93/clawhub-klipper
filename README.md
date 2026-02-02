# ClawHub Klipper Skills

A collection of safety-conscious scripts for managing Klipper/Moonraker 3D printers via OpenClaw.

## 🚀 Overview

These scripts allow OpenClaw to interact with your 3D printer for monitoring and critical control. They are designed with safety in mind, requiring explicit confirmation for actions that could affect a print in progress.

### ⚠️ Safety Warning

Remote control of a 3D printer carries inherent risks, including fire hazards if left unattended.
- **Never leave a printer unattended while it is heating or printing.**
- **The Confirmation System:** Destructive or print-altering commands (Pause, Resume, Cancel) require a `--confirm` flag. This ensures the AI agent explicitly requests your permission before acting.

## 🛠️ Installation

1. Ensure the scripts are in your OpenClaw skills directory.
2. Make scripts executable:
   ```bash
   chmod +x scripts/*.sh
   ```

## 📖 Commands

### Monitoring
- `status.sh [host] [port]`: Get printer status, temperatures, and progress.
- `snapshot.sh [host] [port] [path]`: Capture a webcam image (auto-timestamps if path is omitted).

### Control (Confirmation Required)
- `pause.sh [host] [port] --confirm`: Pause the current print.
- `resume.sh [host] [port] --confirm`: Resume a paused print.
- `cancel.sh [host] [port] --confirm`: Cancel the current print.

### Emergency (Immediate)
- `emergency_stop.sh [host] [port]`: **IMMEDIATE** halt of all motion and heating. Use only in emergencies.

## ⚙️ Configuration

Default `host` is `localhost` and `port` is `7125`.

Example:
```bash
./scripts/status.sh 192.168.1.100 7125
```
