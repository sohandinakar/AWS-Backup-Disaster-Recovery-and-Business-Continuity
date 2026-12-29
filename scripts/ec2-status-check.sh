#!/bin/bash

# EC2 Instance Status Check
# Primary Region: Mumbai
# DR Region: Singapore

PRIMARY_REGION="ap-south-1"
DR_REGION="ap-southeast-1"

echo "======================================"
echo " EC2 Instance Status Check"
echo "======================================"

echo ""
echo "Checking Mumbai EC2 Instances..."

aws ec2 describe-instances \
    --region "$PRIMARY_REGION" \
    --query 'Reservations[*].Instances[*].[InstanceId,Tags[?Key==`Name`]|[0].Value,State.Name,InstanceType]' \
    --output table

echo ""
echo "Checking Singapore EC2 Instances..."

aws ec2 describe-instances \
    --region "$DR_REGION" \
    --query 'Reservations[*].Instances[*].[InstanceId,Tags[?Key==`Name`]|[0].Value,State.Name,InstanceType]' \
    --output table

echo ""
echo "EC2 status check completed."