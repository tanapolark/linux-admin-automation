# The Guardian Stack: Automated Linux Server Management

A suite of Bash scripts designed for proactive server monitoring and automated recovery. Built as part of my journey to becoming a Cloud Engineer in 2026.

## Features
- **Resource Monitor**: Checks disk usage and automatically triggers cleanup when thresholds are met.
- **Log Management**: Automatically archives old logs to maintain system storage health.
- **Service Sentinel**: Monitors critical services (like Cron) and restarts them immediately if they go down.

## Tech Stack
- **OS**: Linux (Ubuntu/WSL)
- **Scripting**: Bash (Shell Scripting)
- **Automation**: Crontab
- **Tools**: Nvim, Awk, Sed, Pgrep
