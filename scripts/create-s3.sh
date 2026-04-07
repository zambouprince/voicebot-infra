
#!/bin/bash
set -e

AWS="/mnt/c/Program Files/Amazon/AWSCLIV2/aws.exe"

BUCKET_NAME="voicebot-audio-prince"
echo "Creating S3 bucket: $BUCKET_NAME"

if "$AWS" s3api head-bucket --bucket $BUCKET_NAME 2>/dev/null; then
  echo "Bucket already exists"
else
  echo "Creating bucket..."
  "$AWS" s3api create-bucket \
    --bucket $BUCKET_NAME \
    --region ca-central-1 \
    --create-bucket-configuration LocationConstraint=ca-central-1
fi
echo "Enabling versioning..."

"$AWS" s3api put-bucket-versioning \
  --bucket $BUCKET_NAME \
  --versioning-configuration Status=Enabled

echo "Adding lifecycle rule..."

"$AWS" s3api put-bucket-lifecycle-configuration \
  --bucket $BUCKET_NAME \
  --lifecycle-configuration '{
    "Rules": [{
      "ID": "Transition to Glacier",
      "Status": "Enabled",
      "Filter": {},
      "Transitions": [{
        "Days": 90,
        "StorageClass": "GLACIER"
      }]
    }]
  }'

echo "S3 setup complete!"
echo "Bucket: $BUCKET_NAME"
