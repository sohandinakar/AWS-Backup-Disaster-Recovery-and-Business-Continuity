# AWS Backup Monitoring and Alerting

## 1. Project Overview

This document describes the monitoring and notification configuration for the AWS Backup, Disaster Recovery and Business Continuity project.

## 2. AWS Backup Monitoring

The AWS Backup Dashboard was checked to review backup job activity.

Verified results:
- Completed backup jobs: 6
- Failed backup jobs: 0
- Expired backup jobs: 0
- Completed jobs with issues: 0

The Mumbai backup vault contained 5 completed recovery points from the custom backup plan.

The Singapore DR backup vault contained 5 completed cross-Region recovery points.

## 3. CloudWatch Monitoring

The AWS Backup metrics were inspected in Amazon CloudWatch under the Backup metrics category.

The following metrics were checked:
- NumberOfBackupJobsRunning
- NumberOfBackupJobsCompleted
- NumberOfRecoveryPointsCompleted

No datapoints were available for these metrics during the checks. Therefore, no CloudWatch alarm was created.

## 4. Amazon SNS Notifications

SNS topic:
- Name: BCDR-Mumbai-Alerts
- Region: ap-south-1 (Mumbai)
- Email subscription: Confirmed

The SNS topic was configured to allow AWS Backup to publish notifications.

The Mumbai backup vault was connected to this SNS topic.

Configured notification events:
- BACKUP_JOB_COMPLETED
- BACKUP_JOB_FAILED
- COPY_JOB_SUCCESSFUL
- COPY_JOB_FAILED
- RESTORE_JOB_COMPLETED
- RESTORE_JOB_FAILED

The configuration was verified using the AWS CLI command:

    aws backup get-backup-vault-notifications --backup-vault-name Mumbai-BCDR-Backup-Vault

## 5. Conclusion

AWS Backup job activity and cross-Region recovery points were verified.

Amazon SNS notifications were configured for backup, copy, and restore job outcomes. CloudWatch Backup metrics were inspected, but no datapoints were available during the checks.

This completes the implemented backup monitoring and SNS notification configuration.
