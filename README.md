# Assignment 1 – System Configuration and Simple Service

## Overview
This assignment configures an Ubuntu system to install traceroute and finger packages, create a folder structure and an empty file, and set up a simple systemd service that logs every 6 minutes the top 10 memory consuming processes.

## Files Included
- `README.md` - the file that explains the usage and workflow
- `configure_system.sh` – main script to configure the system automatically.
- `simpleService.sh` – script run by the service; logs date/time and top 10 processes by memory usage.
- `simpleService.service` – systemd service definition for running `simpleService.sh`.
- `simpleService.timer` – systemd timer to trigger the service every 6 minutes.
- `ai_usage.txt` – description of AI tools usage during this assignment.

## How to use
1. Make sure all the files are in the same directory.

2. Make scripts executable:
```bash
chmod +x configure_system.sh simpleService.sh simpleService.service simpleService.timer
```

3. Run the configuration script:
```bash
./configure_system.sh
```
This script will:
- Install the required packages: `traceroute` and `finger`.
- Create folder `/etc/starman/cfg` and place an empty `config.txt` inside.
- Move `simpleService.sh` to `/etc/`.
- Install `simpleService.service` and `simpleService.timer` in `/etc/systemd/system`.
- Reload systemd and enable/start the timer.

4. Verify that the timer is active:
```bash
systemctl list-timers | grep simpleService
```

5. Check the log of the service:
```bash
cat /var/log/simpleService.log
```

## System Tuning
- Installed additional network and user information tools (`traceroute`, `finger`).
- Created a dedicated configuration folder `/etc/starman/cfg` with `config.txt`.
- Added a systemd service and timer to automate monitoring of top memory-consuming processes.

## Service Functionality
- The service runs every 6 minutes (controlled by `simpleService.timer`).
- Each run appends to `/var/log/simpleService.log`:
  - Current date and time (Kyiv timezone).
  - Top 10 processes by memory usage (`%MEM`).
  - Separator for readability.

This provides a continuous log of system memory usage without user interaction.