# Automated Linux Incremental Backup Utility (`backup.sh`)

A lightweight, dependency-free Bash utility built and tested on **WSL (Windows Subsystem for Linux)** that automates incremental backups on Linux. It scans a target directory, filters files modified within the last 24 hours using Unix timestamps, bundles them into a timestamped `.tar.gz` archive, and moves the archive safely to a destination directory.

---

## Problem It Solves & Why I Built It

Manual file backups are easy to forget, and copying unchanged files repeatedly wastes time and storage space. Meanwhile, relying on copy-pasted scripts or black-box tools without understanding the underlying mechanics leaves gaps when paths, permissions, or schedules need to be controlled.

I built this project on **WSL** as a hands-on practical application of Linux and Bash scripting fundamentals after completing **IBM's Hands-on Introduction to Linux Commands and Shell Scripting** course—turning core concepts (file metadata, timestamps, arrays, `tar`/`gzip`, and `cron`) into a working, self-contained utility built from scratch.

---

## Key Features

- **CLI Argument & Path Validation:** Verifies the exact number of positional arguments (`$#`) and checks directory existence (`-d`) before executing any file operations.
- **24-Hour Delta Filtering:** Compares each file's last modification timestamp (`date -r <file> +%s`) against the 24-hour cutoff (`currentTS - 86400`) to archive only recently modified files.
- **Human-Readable Archive Naming:** Generates collision-free archives formatted as `backup-YYYY-MM-DD_HH-MM-SS.tar.gz`.
- **Safe Path Resolution:** Resolves the destination's absolute path (`pwd`) before switching directories to prevent broken relative paths.
- **Cron-Ready Automation:** Designed to run unattended as a scheduled background job via `cron` within a WSL environment.

---

## How It Works

```text
[cron Trigger (0 0 * * *)]
         │
         ▼
[1. Validate CLI Args & Directories ($1, $2)]
         │
         ▼
[2. Calculate 24h Cutoff: currentTS - 86400]
         │
         ▼
[3. Iterate Files & Compare Modification Timestamps]
         ├── Modified < 24h  ──► Append to toBackup[] array
         └── Modified >= 24h ──► Skip
         │
         ▼
[4. Compress Array into backup-YYYY-MM-DD_HH-MM-SS.tar.gz]
         │
         ▼
[5. Move Archive to Resolved Destination Path]
