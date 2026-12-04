# Linux Time-Based Backup Utility

A Bash-based backup utility that identifies directory entries modified within the last 24 hours, compresses them into timestamped archives, and moves the archives to a specified destination.

Built as a hands-on project after completing the **IBM Hands-on Introduction to Linux Commands and Shell Scripting** course.

## Overview

Managing backups manually can be repetitive and easy to forget. This project uses Bash scripting and Linux utilities to automate the selection and archiving of recently modified directory entries.

The script accepts a source directory and a destination directory, checks modification timestamps, and creates a compressed archive containing matching entries.

The project also uses **Cron** to schedule automatic execution.

## Features

- **CLI Argument Validation:** Ensures exactly two directory arguments are provided.
- **Directory Validation:** Checks that both source and destination paths exist.
- **24-Hour Time Filtering:** Calculates a cutoff using the current Unix timestamp.
- **Modification-Time Comparison:** Selects entries modified within the last 24 hours.
- **Bash Array Handling:** Stores selected entries in an indexed array.
- **Compressed Archives:** Uses `tar` with gzip compression.
- **Timestamped Naming:** Generates readable archive names.
- **Destination Path Resolution:** Resolves the destination to an absolute path.
- **Cron Scheduling:** Runs the backup script automatically according to a configured schedule.

## Workflow

```text
       [Cron Trigger]
         (Scheduled Job)
               │
               ▼
       [1. Validate CLI Args
          & Directories ($1, $2)]
               │
               ▼
       [2. Calculate 24h Cutoff
          currentTS - 86400]
               │
               ▼
       [3. Iterate Directory Entries
          & Compare Modification Timestamps]
               │
          ┌────┴───────────┐
          ▼                ▼
   Modified < 24h     Modified ≥ 24h
          │                │
          ▼                ▼
   Append to          Skip Entry
   toBackup[]
          │
          └──────┬─────────┘
                 ▼
       [4. Compress Selected Entries
        into Timestamped .tar.gz Archive]
                 │
                 ▼
       [5. Move Archive to
          Resolved Destination Path]
```

### Workflow Explanation

1. **Cron Trigger:** Executes the backup script automatically according to the configured schedule.
2. **Validate Arguments:** Checks that the required arguments and directories are valid.
3. **Calculate the Cutoff:** Subtracts 86,400 seconds (24 hours) from the current Unix timestamp.
4. **Scan and Filter:** Iterates over entries matched by the shell's `*` pattern and compares their modification timestamps against the cutoff.
5. **Create the Archive:** Compresses the selected entries into a timestamped `.tar.gz` archive.
6. **Move the Archive:** Moves the generated archive to the resolved destination directory.

## Project Structure

```text
backup_project/
├── backup.sh
├── README.md
├── .gitignore
├── source/
│   ├── README.md
│   ├── config.json
│   ├── notes.txt
│   └── old_archive.log
└── destination/
    ├── backup-2026-12-04_01-24-01.tar.gz
    ├── backup-2026-12-04_01-25-01.tar.gz
    ├── backup-2026-12-04_01-26-01.tar.gz
    └── backup-2026-12-04_01-27-01.tar.gz
```

**Cron configuration:** The user's Crontab is configured separately from the project directory. It is not a file shown by `tree -a` unless you explicitly save a copy of the schedule inside the repository.

## Technologies & Tools

- **Bash** — scripting and automation.
- **Linux CLI** — directory navigation and file handling.
- **GNU tar** — archive creation and gzip compression.
- **date** — timestamp generation and modification-time retrieval.
- **WSL2 / Ubuntu** — development and testing environment.
- **Cron** — scheduled execution.

## Requirements

- Linux environment or WSL2 with Ubuntu.
- Bash.
- `tar`.
- Cron service.

## Usage

Make the script executable:

```bash
chmod +x backup.sh
```

Run manually:

```bash
./backup.sh source destination
```

Where:

- `source` is the directory to scan.
- `destination` is the directory where archives will be stored.

## Archive Naming

Archives use the following naming format:

```text
backup-YYYY-MM-DD_HH-MM-SS.tar.gz
```

Example:

```text
backup-2026-12-04_01-24-01.tar.gz
```

## Cron Scheduling

Cron is used to execute the backup script automatically.

The message:

```text
crontab: installing new crontab
```

indicates that the new user crontab was installed.

The actual schedule is defined in the user's crontab and is separate from `backup.sh`.

## Current Implementation Notes & Limitations

- The script scans top-level entries matched by `*`; hidden entries are not included by default.
- If a selected entry is a directory, `tar` archives it recursively.
- Selection is based on modification timestamps.
- Archive names have second-level timestamp precision, so two runs within the same second could produce the same name.
- The script does not currently implement automatic restoration, encryption, remote storage, or archive integrity verification.

## Learning Outcomes

Through this project, I practiced:

- Bash scripting and command-line arguments.
- Directory validation and path resolution.
- Unix timestamps and modification-time comparison.
- Loops, conditional statements, and Bash arrays.
- Archive creation and gzip compression using `tar`.
- Linux task scheduling using Cron.

## Project Status

**Completed:** Core backup script and Cron scheduling configuration.

---

**Author:** Nour Eldin Al-Tamimi

