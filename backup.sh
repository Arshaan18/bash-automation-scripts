#!/bin/bash
SOURCE_DIR="/var/log"
BACKUP_DIR="/home/ubuntu/backups"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="backup_$DATE.tar.gz"

echo "========================================="
echo "           BACKUP SCRIPT                 "
echo "========================================="
echo "Started at: $(date)"

mkdir -p "$BACKUP_DIR"
echo "Backup directory ready: $BACKUP_DIR"

echo "Creating backup..."
tar -czf "$BACKUP_DIR/$BACKUP_FILE" "$SOURCE_DIR" 2>/dev/null

SIZE=$(du -sh "$BACKUP_DIR/$BACKUP_FILE" | cut -f1)
echo "Backup created: $BACKUP_FILE"
echo "Size: $SIZE"

echo "All backups:"
ls -lh "$BACKUP_DIR"

find "$BACKUP_DIR" -name "*.tar.gz" -mtime +7 -delete
echo "Old backups cleaned"
echo "========================================="
echo "           BACKUP COMPLETE               "
echo "========================================="
