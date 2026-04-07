#!/bin/bash
set -e

AWS="/mnt/c/Program Files/Amazon/AWSCLIV2/aws.exe"

SUBNET_ID=$1
SG_ID=$2

if [ -z "$SUBNET_ID" ] || [ -z "$SG_ID" ]; then
  echo "Usage: ./launch-ec2.sh <subnet-id> <security-group-id>"
  exit 1
fi

echo "Finding latest Amazon Linux 2023 AMI..."

AMI_ID=$("$AWS" ec2 describe-images \
  --owners amazon \
  --filters "Name=name,Values=al2023-ami-*" \
  --query "Images | sort_by(@, &CreationDate)[-1].ImageId" \
  --output text | tr -d '\r')

echo "AMI ID: $AMI_ID"

echo "Launching EC2 instance..."

INSTANCE_ID=$("$AWS" ec2 run-instances \
  --image-id $AMI_ID \
  --instance-type t3.micro \
  --key-name voicebot-key \
  --security-group-ids $SG_ID \
  --subnet-id $SUBNET_ID \
  --query "Instances[0].InstanceId" \
  --output text | tr -d '\r')

if [ -z "$INSTANCE_ID" ]; then
  echo "❌ Failed to create instance. Exiting..."
  exit 1
fi

echo "Instance ID: $INSTANCE_ID"

echo "Waiting for instance to be running..."

"$AWS" ec2 wait instance-running --instance-ids $INSTANCE_ID

echo "Fetching Public IP..."

PUBLIC_IP=$("$AWS" ec2 describe-instances \
  --instance-ids $INSTANCE_ID \
  --query "Reservations[0].Instances[0].PublicIpAddress" \
  --output text | tr -d '\r')

echo "EC2 launched successfully!"
echo "Public IP: $PUBLIC_IP"
