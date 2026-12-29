\# AWS Backup and Restore Process



\## 1. Overview



This document explains the backup and restore process implemented in the AWS Disaster Recovery project.



\## 2. Backup Configuration



\- Backup Service: AWS Backup

\- Backup Plan: Mumbai-BCDR-Backup-Plan

\- Backup Rule: Daily-BCDR-Backup-Rule

\- Backup Frequency: Daily

\- Retention Period: 7 Days

\- Primary Region: Mumbai (ap-south-1)

\- DR Region: Singapore (ap-southeast-1)



\## 3. Protected Resources



The backup plan protects the following resources:



\- Amazon EC2

\- Amazon EBS

\- Amazon EFS

\- Amazon RDS



\## 4. Backup Vaults



\*\*Mumbai (Primary):\*\*

\- Mumbai-BCDR-Backup-Vault



\*\*Singapore (Disaster Recovery):\*\*

\- Singapore-BCDR-DR-Vault



\## 5. Cross-Region Backup



AWS Backup copies recovery points from the Mumbai Backup Vault to the Singapore DR Vault using a Cross-Region Copy Job.



\## 6. Restore Process



Recovery points stored in Singapore can be used to restore protected resources during a disaster.



The recovery process includes:



\- EC2 instance recovery

\- EBS volume restoration

\- EFS data recovery

\- RDS database restoration



\## 7. Result



The project demonstrates automated backups, cross-region backup copies and recovery of AWS resources in a separate region.

