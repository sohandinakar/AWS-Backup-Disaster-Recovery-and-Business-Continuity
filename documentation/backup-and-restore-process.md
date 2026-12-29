# AWS Backup and Restore Process



## 1. Project Overview



This document explains how AWS Backup is configured to protect resources in the Mumbai Region and copy recovery points to Singapore.



## 2. Backup Configuration



\- Backup Service: AWS Backup

\- Backup Plan: `Mumbai-BCDR-Backup-Plan`

\- Backup Rule: `Daily-BCDR-Backup-Rule`

\- Backup Frequency: Daily

\- Retention Period: 7 Days

\- Primary Region: Mumbai

\- DR Region: Singapore



## 3. Protected AWS Resources



The backup plan protects these AWS services:



\- Amazon EC2

\- Amazon EBS

\- Amazon EFS

\- Amazon RDS



## 4. Backup Vaults



\*\*Mumbai Primary Backup Vault\*\*



`Mumbai-BCDR-Backup-Vault`



\*\*Singapore DR Backup Vault\*\*



`Singapore-BCDR-DR-Vault`



## 5. Cross-Region Backup



AWS Backup copies recovery points from the Mumbai Backup Vault to the Singapore DR Backup Vault.



This provides an additional copy of backup data in a separate AWS Region.



## 6. Restore Process



The recovery points in Singapore can be used to restore protected resources.



The restore process includes:



\- Restoring EC2 instances

\- Restoring EBS volumes

\- Recovering EFS data

\- Restoring RDS MySQL databases



## 7. Conclusion



AWS Backup helps protect important resources through scheduled backups, backup retention and cross-region backup copies.

