#!/bin/bash

# Author: gyenoch
# Date Created: 2024-07-21
# Time Created: 14:09:01

# Configuration
BACKUP_DIR="C:/Users/USER/Documents/BACKUP"
S3_BUCKET="s3://gyenoch-backup"
LOG_FILE="/var/log/backup.log"
EMAIL="enoch3054@gmail.com"
DATE=$(date +'%Y-%m-%d-%H-%M-%S')

# Function to send email
send_email() {
    local subject="$1"
    local body="$2"
    echo "$body" | blat - -to "$EMAIL" -subject "$subject" -f your-email@gmail.com
}

# Start backup process
send_email "Backup Started" "Backup process has started at $(date)."

# Create backup (replace with your actual backup command)
tar -czf "$BACKUP_DIR/backup-$DATE.tar.gz" C:/Users/USER/Desktop/exams

# Check if backup was successful
if [ $? -ne 0 ]; then
    send_email "Backup Failed" "Backup process failed at $(date). Check the log for details."
    echo "Backup failed at $(date)" >> "$LOG_FILE"
    exit 1
fi

send_email "Backup Successful" "Backup process completed successfully at $(date)."

# Upload to S3
aws s3 cp "$BACKUP_DIR/backup-$DATE.tar.gz" "$S3_BUCKET"

# Check if upload was successful
if [ $? -ne 0 ]; then
    send_email "S3 Upload Failed" "S3 upload failed at $(date). Check the log for details."
    echo "S3 upload failed at $(date)" >> "$LOG_FILE"
    exit 1
fi

send_email "S3 Upload Successful" "Backup uploaded to S3 successfully at $(date)."
echo "Backup and upload completed successfully at $(date)" >> "$LOG_FILE"
