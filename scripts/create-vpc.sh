#!/bin/bash
set -e
AWS="/mnt/c/Program Files/Amazon/AWSCLIV2/aws.exe"

echo "Creating VPC..."

VPC_ID=$("$AWS" ec2 create-vpc \
  --cidr-block 10.0.0.0/16 \
  --query 'Vpc.VpcId' \
  --output text | tr -d '\r')

echo "VPC ID: $VPC_ID"

"$AWS" ec2 create-tags --resources $VPC_ID \
  --tags Key=Project,Value=voicebot Key=Owner,Value=prince

"$AWS" ec2 modify-vpc-attribute \
  --vpc-id $VPC_ID \
  --enable-dns-hostnames

echo "Creating Subnet..."

SUBNET_ID=$("$AWS" ec2 create-subnet \
  --vpc-id $VPC_ID \
  --cidr-block 10.0.1.0/24 \
  --query 'Subnet.SubnetId' \
  --output text | tr -d '\r')

echo "Subnet ID: $SUBNET_ID"
"$AWS" ec2 modify-subnet-attribute \
  --subnet-id $SUBNET_ID \
  --map-public-ip-on-launch

echo "Creating Internet Gateway..."

IGW_ID=$("$AWS" ec2 create-internet-gateway \
  --query 'InternetGateway.InternetGatewayId' \
  --output text | tr -d '\r')

"$AWS" ec2 attach-internet-gateway \
  --vpc-id $VPC_ID \
  --internet-gateway-id $IGW_ID

echo "Creating Route Table..."

RT_ID=$("$AWS" ec2 create-route-table \
  --vpc-id $VPC_ID \
  --query 'RouteTable.RouteTableId' \
  --output text | tr -d '\r')

"$AWS" ec2 create-route \
  --route-table-id $RT_ID \
  --destination-cidr-block 0.0.0.0/0 \
  --gateway-id $IGW_ID

"$AWS" ec2 associate-route-table \
  --subnet-id $SUBNET_ID \
  --route-table-id $RT_ID

echo "VPC setup complete!"
echo "VPC: $VPC_ID | Subnet: $SUBNET_ID"
