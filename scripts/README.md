# VoiceBot Infrastructure Automation

## Overview
This project automates AWS infrastructure setup using Bash scripts and AWS CLI.

## Scripts

### VPC
- create-vpc.sh → Creates VPC, subnet, internet gateway, route table

### EC2
- launch-ec2.sh → Launch EC2 instance
- stop-ec2.sh → Stop instance
- terminate-ec2.sh → Terminate instance

### Storage
- create-dynamodb.sh → Create DynamoDB table + enable PITR
- create-s3.sh → Create S3 bucket with versioning and lifecycle rules

## Usage

Run scripts from WSL:

```bash
./scripts/create-vpc.sh
./scripts/launch-ec2.sh
