#!/bin/bash

AWS="/mnt/c/Program Files/Amazon/AWSCLIV2/aws.exe"

INSTANCE_ID=$1

echo "Terminating instance: $INSTANCE_ID"

"$AWS" ec2 terminate-instances --instance-ids $INSTANCE_ID

echo "Terminated."
