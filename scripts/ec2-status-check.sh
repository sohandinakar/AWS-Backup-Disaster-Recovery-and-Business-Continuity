```bash
#!/bin/bash

# Check EC2 instances in Mumbai and Singapore

echo "Checking Mumbai EC2 Instances..."
aws ec2 describe-instances \
    --region ap-south-1 \
    --query 'Reservations[*].Instances[*].[InstanceId,State.Name]' \
    --output table

echo "Checking Singapore EC2 Instances..."
aws ec2 describe-instances \
    --region ap-southeast-1 \
    --query 'Reservations[*].Instances[*].[InstanceId,State.Name]' \
    --output table
```