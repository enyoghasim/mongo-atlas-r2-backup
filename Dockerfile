FROM alpine:latest

RUN apk add --no-cache \
  bash \
  mongodb-tools \
  aws-cli \
  tzdata

WORKDIR /app

COPY backup-mongo.sh /app/backup-mongo.sh
RUN chmod +x /app/backup-mongo.sh

CMD ["tail", "-f", "/dev/null"]