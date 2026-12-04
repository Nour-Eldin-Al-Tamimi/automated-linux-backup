#!/bin/bash

# Validate arguments and directory paths
if [ $# != 2 ]; then
  echo "Use ./backup.sh target-directory-name destination-directory-name"
  exit 1
fi

if [ ! -d "$1" ] || [ ! -d "$2" ]; then
  echo "invalid paths"
  exit 1
fi

# Initialize paths and archive name
target="$1"
destination="$2"
echo "$target"
echo "$destination"

currentTS=$(date +%s)
readableDate=$(date +"%Y-%m-%d_%H-%M-%S")
backupfilename="backup-$readableDate.tar.gz"

# Resolve absolute destination path and enter target directory
orgpath=$(pwd)
cd "$destination" || exit 1
destpath=$(pwd)
cd "$orgpath" || exit 1
cd "$target" || exit 1

# Filter files modified within the last 24 hours
yesterdayTS=$((currentTS - 24 * 60 * 60))
declare -a toBackup

for file in *; do
  if [ $(date -r "$file" +%s) -gt $yesterdayTS ]; then
    toBackup+=("$file")
  fi
done

# Create archive if matching files exist
if [ ${#toBackup[@]} -gt 0 ]; then
  tar -czvf "$backupfilename" "${toBackup[@]}"
  mv "$backupfilename" "$destpath"
else
  echo "No files modified in the last 24 hours"
fi
