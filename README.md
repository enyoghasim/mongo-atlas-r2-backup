# Mongo Atlas R2 Backup

Small containerized utility to back up a MongoDB Atlas database and upload the archive to Cloudflare R2.

## Requirements

- Docker
- MongoDB Atlas connection string
- Cloudflare R2 bucket and S3 access keys

## Setup

1. Copy the example env file and fill in values:

   ```bash
   cp .env.example .env
   ```

2. Build the image:

   ```bash
   docker build -t mongo-atlas-r2-backup .
   ```

3. Run the container (env file required):

   ```bash
   docker run --rm --env-file .env mongo-atlas-r2-backup /app/backup-mongo.sh
   ```

## Environment variables

- `MONGO_URI`: MongoDB Atlas connection string.
- `R2_ACCOUNT_ID`: Cloudflare account ID used for the R2 endpoint.
- `R2_BUCKET_NAME`: R2 bucket name to store backups.
- `AWS_ACCESS_KEY_ID`: R2 S3 access key ID.
- `AWS_SECRET_ACCESS_KEY`: R2 S3 secret access key.
- `AWS_DEFAULT_REGION`: Use `auto` for R2.

## Notes

- The container does not run the backup automatically; you must invoke `/app/backup-mongo.sh` or use a scheduler like Dokploy.
- Each run creates a timestamped archive and uploads it to `s3://$R2_BUCKET_NAME/mongodb/`.
