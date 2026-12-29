\# AWS Resource Inventory



\## Project Overview



This document contains the main AWS resources created for the Multi-Region Backup and Disaster Recovery project.



\## 1. Mumbai Region - Primary



\*\*Region:\*\* `ap-south-1`



\*\*VPC:\*\* `BCDR-Mumbai-VPC`



\*\*VPC CIDR:\*\* `10.0.0.0/16`



\### AWS Resources



\- EC2: `BCDR-Mumbai-EC2`

\- EC2: `BCDR-Mumbai-EC2-02`

\- EBS: `Mumbai-BCDR-Data-Volume`

\- EFS: `Mumbai-BCDR-Shared-EFS`

\- S3: `sohan-bcdr-mumbai-2026`

\- RDS: `BCDR-Mumbai-MySQL`

\- Backup Vault: `Mumbai-BCDR-Backup-Vault`

\- Backup Plan: `Mumbai-BCDR-Backup-Plan`

\- DLM Policy: `Mumbai-BCDR-EBS-Daily-Backup-Policy`

\- SNS Topic: `BCDR-Mumbai-Alerts`



\## 2. Singapore Region - Disaster Recovery



\*\*Region:\*\* `ap-southeast-1`



\*\*VPC:\*\* `BCDR-Singapore-VPC`



\*\*VPC CIDR:\*\* `10.1.0.0/16`



\### AWS Resources



\- EC2: `BCDR-Singapore-EC2`

\- EC2: `BCDR-Singapore-EC2-02`

\- EBS: `Singapore-BCDR-Restored-Data-Volume`

\- EFS: `Singapore-BCDR-DR-EFS`

\- S3: `sohan-bcdr-singapore-2026`

\- RDS: `BCDR-Singapore-Restore-MySQL`

\- Backup Vault: `Singapore-BCDR-DR-Vault`



\## 3. Project Network Configuration



\### Mumbai Subnets



\- Public Subnet 1: `10.0.1.0/24`

\- Public Subnet 2: `10.0.2.0/24`

\- Private Subnet 1: `10.0.11.0/24`

\- Private Subnet 2: `10.0.12.0/24`



\### Singapore Subnets



\- Public Subnet 1: `10.1.1.0/24`

\- Public Subnet 2: `10.1.2.0/24`

\- Private Subnet 1: `10.1.11.0/24`

\- Private Subnet 2: `10.1.12.0/24`



\## 4. Project Summary



The project uses AWS resources across two Regions:



\- Mumbai is the primary environment.

\- Singapore is the disaster recovery environment.

\- AWS Backup provides backup and cross-region copy functionality.

\- Recovery resources are available in Singapore.



\*\*Note:\*\* Resource status and availability may change after AWS resource cleanup.

