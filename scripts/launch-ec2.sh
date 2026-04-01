#!/bin/bash

AWS="/mnt/c/Program Files/Amazon/AWSCLIV2/aws.exe"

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
  --security-group-ids sg-066cf72ef6bbfe705 \
  --subnet-id subnet-0a790ee66fc856bc4 \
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
