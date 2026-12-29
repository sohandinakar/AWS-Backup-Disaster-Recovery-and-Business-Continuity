# AWS Backup, Disaster Recovery & Business Continuity

### Multi-Region Architecture | Mumbai (Primary) → Singapore (Disaster Recovery)

<p align="center">
  <img src="https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws" alt="AWS">
  <img src="https://img.shields.io/badge/Project-Disaster%20Recovery-blue" alt="Disaster Recovery">
  <img src="https://img.shields.io/badge/Architecture-Multi--Region-green" alt="Multi-Region">
  <img src="https://img.shields.io/badge/Status-Completed-success" alt="Completed">
</p>

## AWS Backup, Disaster Recovery and Business Continuity Architecture

<p align="center">
  <img src="architecture/AWS-Multi-Region-Backup-Architecture.png" alt="AWS Multi-Region Backup Architecture" width="100%">
</p>

<p align="center">
  <em>Figure: AWS Backup, Disaster Recovery and Business Continuity Architecture</em>
</p>

## 1. Project Overview

This project demonstrates a multi-region AWS Backup, Disaster Recovery (DR), and Business Continuity solution.

The primary infrastructure is deployed in the **Mumbai Region (ap-south-1)**, while the disaster recovery environment is configured in the **Singapore Region (ap-southeast-1)**.

The solution uses AWS Backup and cross-region backup copies to protect important AWS resources and support recovery in another AWS Region.

The project covers backup configuration, recovery point management, cross-region copying, infrastructure restoration, monitoring, and disaster recovery validation.

### Project Objectives

- Configure a primary AWS environment in Mumbai.
- Create a secondary disaster recovery environment in Singapore.
- Protect EC2, EBS, EFS, and RDS resources using AWS Backup.
- Configure scheduled backups with a defined retention period.
- Copy recovery points from Mumbai to Singapore.
- Restore protected resources in the DR Region.
- Configure backup notifications using Amazon SNS.
- Validate the backup and recovery workflow.

## 2. Architecture

The solution follows a primary-to-disaster-recovery architecture.

### Architecture Flow

1. AWS resources run in the Mumbai primary Region.
2. AWS Backup protects the configured resources.
3. Scheduled backup jobs create recovery points in the Mumbai backup vault.
4. Cross-region backup copies transfer recovery points to the Singapore DR backup vault.
5. Protected resources can be restored in Singapore using the available recovery points.
6. Amazon SNS provides backup event notifications.

### Mermaid Architecture Diagram

```mermaid
flowchart LR
  subgraph SIN["DR Region - Singapore (ap-southeast-1) | VPC 10.1.0.0/16"]
    direction TB
    subgraph AZ1["Private Subnet 1 - 10.1.11.0/24"]
      EC2R1["Recovered EC2<br/>Singapore-BCDR-EC2"]
    end
    subgraph AZ2["Private Subnet 2 - 10.1.12.0/24"]
      EC2R2["Recovered EC2<br/>Singapore-BCDR-EC2-02"]
    end
    AMI["Copied EC2 AMI"]
    EBSR[("Restored EBS<br/>Singapore-BCDR-Restored-Data-Volume")]
    EFSR[("DR EFS<br/>Singapore-BCDR-DR-EFS")]
    RDSR[("Restored RDS MySQL<br/>BCDR-Singapore-Restore-MySQL")]
    S3S[("S3 Bucket<br/>sohan-bcdr-singapore-2026")]
    SVAULT[("Singapore-BCDR-DR-Vault")]
    AMI --> EC2R1
    EC2R1 --- EFSR
    EC2R2 --- EFSR
  end

  subgraph MUM["Primary Region - Mumbai (ap-south-1) | VPC 10.0.0.0/16"]
    direction TB
    subgraph AZ3["Availability Zone 1"]
      EC2A["EC2 Instance<br/>BCDR-Mumbai-EC2"]
    end
    subgraph AZ4["Availability Zone 2"]
      EC2B["EC2 Instance<br/>BCDR-Mumbai-EC2-02"]
    end
    EBS[("EBS Volume<br/>Mumbai-BCDR-Data-Volume")]
    EFS[("Amazon EFS<br/>Mumbai-BCDR-Shared-EFS")]
    RDS[("RDS MySQL<br/>BCDR-Mumbai-MySQL")]
    S3M[("S3 Bucket<br/>sohan-bcdr-mumbai-2026")]
    DLM["Data Lifecycle Manager<br/>Daily EBS Snapshots"]
    BK[("AWS Backup<br/>Mumbai-BCDR-Backup-Vault")]
    SNS["Amazon SNS<br/>BCDR-Mumbai-Alerts"]
    EC2A --- EFS
    EC2B --- EFS
    EC2A --> EBS
    EBS --> DLM
    EC2A --> BK
    EBS --> BK
    EFS --> BK
    RDS --> BK
    BK --> SNS
  end

  BK -- "Cross-Region Copy Job" --> SVAULT
  EBS -- "Snapshot Copy + Restore" --> EBSR
  RDS -- "Snapshot Copy + Restore" --> RDSR
  EC2A -- "AMI Copy" --> AMI
  S3M -- "Cross-Region Replication" --> S3S
```

## 3. AWS Services and Technologies

| Service / Tool | Purpose |
|---|---|
| Amazon EC2 | Compute instances in primary and DR environments |
| Amazon EBS | Block storage and volume backup |
| Amazon EFS | Shared file storage |
| Amazon S3 | Object storage |
| Amazon RDS MySQL | Managed relational database |
| Amazon VPC | Network isolation |
| Public and Private Subnets | Network segmentation |
| Internet Gateway | Internet connectivity for public subnets |
| NAT Gateway | Outbound internet connectivity for private subnets |
| Security Groups | Instance and database traffic control |
| AWS Backup | Centralized backup management |
| Backup Vault | Secure storage for recovery points |
| Amazon CloudWatch | Backup monitoring |
| Amazon SNS | Backup event notifications |
| AWS Data Lifecycle Manager | EBS snapshot lifecycle management |
| AWS IAM | Access and permissions management |

**Tools:** AWS Management Console, Linux, SSH, Git, and GitHub.

## 4. AWS Resource Inventory

### Regional Configuration

| Configuration | Mumbai (Primary) | Singapore (DR) |
|---|---|---|
| AWS Region | ap-south-1 | ap-southeast-1 |
| VPC | BCDR-Mumbai-VPC | BCDR-Singapore-VPC |
| VPC CIDR | 10.0.0.0/16 | 10.1.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 | 10.1.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 | 10.1.2.0/24 |
| Private Subnet 1 | 10.0.11.0/24 | 10.1.11.0/24 |
| Private Subnet 2 | 10.0.12.0/24 | 10.1.12.0/24 |

### Compute Resources

| Resource | Mumbai | Singapore |
|---|---|---|
| EC2 Instance 1 | BCDR-Mumbai-EC2 | BCDR-Singapore-EC2 |
| EC2 Instance 2 | BCDR-Mumbai-EC2-02 | BCDR-Singapore-EC2-02 |

### Storage and Database Resources

| Resource | Mumbai | Singapore |
|---|---|---|
| EBS Volume | Mumbai-BCDR-Data-Volume | Singapore-BCDR-Restored-Data-Volume |
| EFS File System | Mumbai-BCDR-Shared-EFS | Singapore-BCDR-DR-EFS |
| S3 Bucket | sohan-bcdr-mumbai-2026 | sohan-bcdr-singapore-2026 |
| RDS Database | BCDR-Mumbai-MySQL | BCDR-Singapore-Restore-MySQL |

### Backup and Monitoring Resources

| Resource | Name |
|---|---|
| Mumbai Backup Vault | Mumbai-BCDR-Backup-Vault |
| Singapore DR Vault | Singapore-BCDR-DR-Vault |
| AWS Backup Plan | Mumbai-BCDR-Backup-Plan |
| Backup Rule | Daily-BCDR-Backup-Rule |
| EBS Lifecycle Policy | Mumbai-BCDR-EBS-Daily-Backup-Policy |
| SNS Topic | BCDR-Mumbai-Alerts |

## 5. Project Requirements and Completion

The following components were configured as part of the project:

- [x] Mumbai primary VPC and networking.
- [x] Singapore disaster recovery VPC and networking.
- [x] EC2 instances in both Regions.
- [x] EBS volumes and backup configuration.
- [x] EFS file systems in both Regions.
- [x] S3 buckets in both Regions.
- [x] RDS MySQL database configuration.
- [x] AWS Backup vaults in both Regions.
- [x] Daily AWS Backup plan and retention configuration.
- [x] Cross-region backup copy configuration.
- [x] EBS Data Lifecycle Manager policy.
- [x] Amazon SNS backup notifications.
- [x] Recovery point validation.
- [x] Disaster recovery restoration activities.

## 6. Implementation Details

### 6.1 Networking

Created separate VPCs in Mumbai and Singapore.

Each VPC contains:
- Two public subnets.
- Two private subnets.
- Internet Gateway.
- NAT Gateway.
- Route tables.
- Security Groups.

The networking configuration provides separate environments for the primary infrastructure and disaster recovery resources.

### 6.2 Amazon EC2

Created EC2 instances in both AWS Regions.

The Mumbai instances represent the primary compute environment, while the Singapore instances provide the DR environment.

### 6.3 Amazon EBS

Created and attached EBS storage volumes to EC2 instances.

Configured an EBS lifecycle policy using AWS Data Lifecycle Manager to automate snapshot management.

### 6.4 Amazon EFS

Created an EFS file system in each Region to provide shared file storage.

Configured the required mount targets and network access.

### 6.5 Amazon S3

Created separate S3 buckets in Mumbai and Singapore.

Configured bucket security settings, including Block Public Access and server-side encryption.

### 6.6 Amazon RDS

Created a MySQL database in the Mumbai primary Region and configured the Singapore environment for disaster recovery restoration.

Configured the required DB subnet groups and security group access.

### 6.7 AWS Backup

Configured AWS Backup to centrally manage backups of supported resources.

**Backup configuration:**

| Setting | Configuration |
|---|---|
| Backup Plan | Mumbai-BCDR-Backup-Plan |
| Backup Rule | Daily-BCDR-Backup-Rule |
| Backup Frequency | Daily |
| Retention Period | 7 Days |
| Source Region | Mumbai |
| Destination Region | Singapore |
| Source Vault | Mumbai-BCDR-Backup-Vault |
| Destination Vault | Singapore-BCDR-DR-Vault |

Configured cross-region backup copying to store recovery points in Singapore.

## 7. Disaster Recovery Validation

Validated the backup and disaster recovery workflow using available recovery points.

### Validation Activities

1. Verified backup jobs in the Mumbai Region.
2. Checked recovery points in the Mumbai backup vault.
3. Verified cross-region backup copies in the Singapore DR vault.
4. Selected available recovery points for restoration.
5. Performed restoration activities in the Singapore Region.
6. Verified the restored resources and their configurations.

### Backup Validation Results

| Validation Item | Result |
|---|---|
| Completed Backup Jobs | 6 |
| Failed Backup Jobs | 0 |
| Expired Backup Jobs | 0 |
| Completed with Issues | 0 |
| Recovery Points in Mumbai Vault | 5 |
| Cross-Region Copies in Singapore Vault | 5 |

These values represent the results observed during the project validation.

## 8. Monitoring and Notifications

Configured monitoring and notification capabilities for backup activities.

### Amazon CloudWatch

Inspected the following backup-related metrics:

- NumberOfBackupJobsRunning
- NumberOfBackupJobsCompleted
- NumberOfRecoveryPointsCompleted

Reviewed the available metrics in CloudWatch during the project.

No CloudWatch alarm was configured because the inspected metrics did not provide datapoints during the validation period.

### Amazon SNS

Created an SNS topic:

`BCDR-Mumbai-Alerts`

Configured the email subscription and confirmed the subscription.

Configured the required publishing permissions and associated the notification settings with the Mumbai backup vault.

Selected relevant backup event types to receive email notifications.

## 9. Security

Implemented the following security configurations:

- Used IAM roles and permissions for AWS service access.
- Configured Security Groups to control inbound and outbound traffic.
- Used private subnets for private resources where applicable.
- Enabled EBS, EFS, and RDS encryption.
- Enabled S3 Block Public Access.
- Configured S3 server-side encryption.
- Used SSH key pairs for secure EC2 access.
- Avoided uploading private keys and credentials to GitHub.
- Masked AWS account IDs in project screenshots.

## 10. Recovery Objectives

The project is designed to support business continuity through scheduled backups and cross-region recovery points.

| Objective | Description |
|---|---|
| RPO | Depends on the configured daily backup schedule and the latest available recovery point. |
| RTO | Depends on restoration time, resource configuration, and application validation. |
| Backup Retention | 7 days |
| Primary Region | Mumbai (ap-south-1) |
| DR Region | Singapore (ap-southeast-1) |

**Note:** RPO and RTO are design considerations for this project. Actual recovery times were not established as guaranteed service levels.

## 11. Cost Control and Cleanup

AWS resources may incur charges while running.

After completing the project and validation, review the resources and remove any that are no longer required.

Important resources to review:

- EC2 instances.
- EBS volumes and snapshots.
- EFS file systems and mount targets.
- NAT Gateways.
- Elastic IP addresses.
- RDS databases.
- S3 buckets and stored objects.
- AWS Backup recovery points and backup vaults.
- CloudWatch resources.
- SNS topics and subscriptions.

Before deleting backup resources, verify that required recovery points and project evidence have been retained.

## 12. Project Documentation

The following documents provide details about the AWS resources, backup configuration, disaster recovery procedures, and monitoring setup.

1. [AWS Resource Inventory](documentation/aws-resource-inventory.md)
2. [AWS Backup and Restore Process](documentation/backup-and-restore-process.md)
3. [Disaster Recovery Procedure](documentation/disaster-recovery-procedure.md)
4. [AWS Backup Monitoring and Alerting](documentation/monitoring-and-alerting.md)

## 13. Repository Structure

```text
AWS-Backup-Disaster-Recovery/
│
├── architecture/
│   └── AWS-Multi-Region-Backup-Architecture.png
│
├── documentation/
│   ├── aws-resource-inventory.md
│   ├── backup-and-restore-process.md
│   ├── disaster-recovery-procedure.md
│   └── monitoring-and-alerting.md
│
├── screenshots/
│   ├── Mumbai/
│   └── Singapore/
│
├── scripts/
│   ├── backup-validation.sh
│   ├── ec2-status-check.sh
│   └── ebs-volume-setup.sh
│
└── README.md
```

## 14. Author

**Sohan Dinakar** - AWS Cloud & DevOps Engineer | Pune, India

[LinkedIn](https://www.linkedin.com/in/sohan-dinakar-15b1662a9/) | [GitHub](https://github.com/sohandinakar)

*Account IDs in screenshots are masked.*
