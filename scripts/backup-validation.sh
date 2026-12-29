#!/bin/bash

# AWS Backup Validation
# Primary Region: Mumbai
# DR Region: Singapore

PRIMARY_REGION="ap-south-1"
DR_REGION="ap-southeast-1"

PRIMARY_VAULT="Mumbai-BCDR-Backup-Vault"
DR_VAULT="Singapore-BCDR-DR-Vault"

echo "======================================"
echo " AWS Backup Validation"
echo "======================================"

echo ""
echo "Checking Mumbai Backup Vault..."

aws backup describe-backup-vault \
    --backup-vault-name "$PRIMARY_VAULT" \
    --region "$PRIMARY_REGION"

echo ""
echo "Checking Singapore DR Backup Vault..."

aws backup describe-backup-vault \
    --backup-vault-name "$DR_VAULT" \
    --region "$DR_REGION"

echo ""
echo "Checking Mumbai Recovery Points..."

aws backup list-recovery-points-by-backup-vault \
    --backup-vault-name "$PRIMARY_VAULT" \
    --region "$PRIMARY_REGION" \
    --query 'RecoveryPoints[*].[ResourceType,Status,CreationDate]' \
    --output table

echo ""
echo "Checking Singapore Recovery Points..."

aws backup list-recovery-points-by-backup-vault \
    --backup-vault-name "$DR_VAULT" \
    --region "$DR_REGION" \
    --query 'RecoveryPoints[*].[ResourceType,Status,CreationDate]' \
    --output table

echo ""
echo "Backup validation completed."