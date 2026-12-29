```bash
#!/bin/bash

# Check AWS Backup in Mumbai and Singapore

echo "Checking Mumbai Backup Vault..."
aws backup describe-backup-vault \
    --backup-vault-name Mumbai-BCDR-Backup-Vault \
    --region ap-south-1

echo "Checking Singapore Backup Vault..."
aws backup describe-backup-vault \
    --backup-vault-name Singapore-BCDR-DR-Vault \
    --region ap-southeast-1

echo "Checking Mumbai Recovery Points..."
aws backup list-recovery-points-by-backup-vault \
    --backup-vault-name Mumbai-BCDR-Backup-Vault \
    --region ap-south-1 \
    --output table

echo "Checking Singapore Recovery Points..."
aws backup list-recovery-points-by-backup-vault \
    --backup-vault-name Singapore-BCDR-DR-Vault \
    --region ap-southeast-1 \
    --output table
```