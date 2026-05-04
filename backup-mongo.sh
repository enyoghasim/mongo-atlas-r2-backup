#!/bin/sh
set -e

DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_NAME="mongodb-atlas-$DATE.archive.gz"
BACKUP_PATH="/tmp/$BACKUP_NAME"

echo "Starting MongoDB Atlas backup..."
echo "Backup file: $BACKUP_NAME"

mongodump \
  --uri="$MONGO_URI" \
  --archive="$BACKUP_PATH" \
  --gzip

echo "MongoDB dump completed."

echo "Uploading backup to Cloudflare R2..."

aws s3 cp "$BACKUP_PATH" "s3://$R2_BUCKET_NAME/mongodb/$BACKUP_NAME" \
  --endpoint-url="https://$R2_ACCOUNT_ID.r2.cloudflarestorage.com"

echo "Upload completed."

rm "$BACKUP_PATH"

echo "Temporary file removed."
echo "Backup successful: $BACKUP_NAME"