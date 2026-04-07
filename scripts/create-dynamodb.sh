#!/bin/bash
set -e
AWS="/mnt/c/Program Files/Amazon/AWSCLIV2/aws.exe"

TABLE_NAME="voicebot-conversations"

echo "Creating DynamoDB table..."

"$AWS" dynamodb create-table \
  --table-name $TABLE_NAME \
  --attribute-definitions AttributeName=conversation_id,AttributeType=S \
  --key-schema AttributeName=conversation_id,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region ca-central-1

echo "Enabling Point-in-Time Recovery..."

"$AWS" dynamodb update-continuous-backups \
  --table-name $TABLE_NAME \
  --point-in-time-recovery-specification PointInTimeRecoveryEnabled=true

echo "DynamoDB setup complete!"
