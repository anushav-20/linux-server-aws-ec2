#!/bin/bash
# Back up a folder to an S3 bucket.
# Usage: ./backup_to_s3.sh [source_dir] [bucket_name]

SOURCE_DIR="${1:-/home/ec2-user/data}"
BUCKET="${2:-my-backup-bucket}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
ARCHIVE="/tmp/backup_${TIMESTAMP}.tar.gz"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "$(date) ERROR: $SOURCE_DIR does not exist" >&2
    exit 1
fi

tar -czf "$ARCHIVE" -C "$SOURCE_DIR" . || { echo "$(date) ERROR: tar failed" >&2; exit 1; }

if aws s3 cp "$ARCHIVE" "s3://${BUCKET}/backups/"; then
    echo "$(date) Backup uploaded: backup_${TIMESTAMP}.tar.gz"
else
    echo "$(date) ERROR: upload failed" >&2
fi

rm -f "$ARCHIVE"
