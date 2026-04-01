#!/bin/bash

AWS="/mnt/c/Program Files/Amazon/AWSCLIV2/aws.exe"

echo "Listing EC2 Instances:"
"$AWS" ec2 describe-instances --query "Reservations[].Instances[].InstanceId" --output text

echo ""

echo "Listing VPCs:"
"$AWS" ec2 describe-vpcs --query "Vpcs[].VpcId" --output text

echo ""

echo "Listing DynamoDB Tables:"
"$AWS" dynamodb list-tables --query "TableNames[]" --output text
