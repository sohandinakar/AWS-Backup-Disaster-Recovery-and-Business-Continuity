```bash
#!/bin/bash

# Format and mount an additional EBS volume on /data

set -e

# Check available volumes
lsblk

# Format the EBS volume (only for a new/empty volume)
sudo mkfs -t xfs /dev/nvme1n1

# Create mount directory
sudo mkdir -p /data

# Mount the EBS volume
sudo mount /dev/nvme1n1 /data

# Create a test file
echo "AWS EBS storage verification" | sudo tee /data/ebs-test.txt

# Verify mounted storage
df -h
```