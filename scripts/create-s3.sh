#!/bin/bash

AWS="/mnt/c/Program Files/Amazon/AWSCLIV2/aws.exe"

BUCKET_NAME="voicebot-audio-prince-$(date +%s)"

echo "Creating S3 bucket: $BUCKET_NAME"

"$AWS" s3api create-bucket \
  --bucket $BUCKET_NAME \
  --region ca-central-1 \
  --create-bucket-configuration LocationConstraint=ca-central-1

echo "Enabling versioning..."

"$AWS" s3api put-bucket-versioning \
  --bucket $BUCKET_NAME \
  --versioning-configuration Status=Enabled

echo "Adding lifecycle rule..."

"$AWS" s3api put-bucket-lifecycle-configuration \
  --bucket $BUCKET_NAME \
  --lifecycle-configuration '{
    "Rules": [{
      "ID": "Delete old files",
      "Status": "Enabled",
      "Filter": {},
      "Expiration": {"Days": 30}
    }]
  }'

echo "S3 setup complete!"
echo "Bucket: $BUCKET_NAME"
