
#!/bin/bash
# Author: Arpita
# Purpose: Create a compressed backup of a folder

# Check whether an argument is provided
if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check whether the folder exists
if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate current timestamp
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

# Create backup filename
FOLDER_NAME=$(basename "$1")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$(dirname "$1")" "$FOLDER_NAME"; then

    # Calculate backup file size
    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Backup filename: $(basename "$BACKUP_FILE")"
    echo "Backup size: $SIZE"

    # Append success message to log
    echo "$TIMESTAMP - SUCCESS - $(basename "$BACKUP_FILE") - Size: $SIZE" >> "$BACKUP_DIR/backup.log"

else
    echo "Error: Backup creation failed."

    # Append failure message to log
    echo "$TIMESTAMP - FAILED - $FOLDER_NAME" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
