#!/bin/bash

LOG_FILE="/home/ec2-user/app_config.log"
REGION="eu-north-1"

echo "========================================" >> $LOG_FILE
echo "Run timestamp: $(date)" >> $LOG_FILE
echo "Fetching parameters from AWS SSM..." >> $LOG_FILE
echo "========================================" >> $LOG_FILE

ENVIRONMENT=$(aws ssm get-parameter \
  --name "/app/environment" \
  --region $REGION \
  --query "Parameter.Value" \
  --output text 2>> $LOG_FILE)

DB_USERNAME=$(aws ssm get-parameter \
  --name "/app/db/username" \
  --region $REGION \
  --query "Parameter.Value" \
  --output text 2>> $LOG_FILE)

DB_PASSWORD=$(aws ssm get-parameter \
  --name "/app/db/password" \
  --with-decryption \
  --region $REGION \
  --query "Parameter.Value" \
  --output text 2>> $LOG_FILE)

if [[ -z "$ENVIRONMENT" || -z "$DB_USERNAME" || -z "$DB_PASSWORD" ]]; then
  echo "ERROR: One or more parameters failed to retrieve." >> $LOG_FILE
  exit 1
fi

echo "Environment : $ENVIRONMENT" >> $LOG_FILE
echo "DB Username : $DB_USERNAME" >> $LOG_FILE
echo "DB Password : $DB_PASSWORD" >> $LOG_FILE
echo "----------------------------------------" >> $LOG_FILE
echo "Parameter retrieval complete." >> $LOG_FILE

echo "Done. Check $LOG_FILE for output."