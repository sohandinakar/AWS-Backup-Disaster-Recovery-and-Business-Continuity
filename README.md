# AWS Backup, Disaster Recovery & Business Continuity

### Multi-Region Architecture | Mumbai (Primary) → Singapore (Disaster Recovery)

<p align="center">
  <img src="https://img.shields.io/badge/AWS-EC2%20%7C%20EBS%20%7C%20EFS%20%7C%20S3%20%7C%20RDS-FF9900?logo=amazonaws&logoColor=white" alt="AWS Services">
  <img src="https://img.shields.io/badge/AWS%20Backup-Cross--Region%20Copy-232F3E" alt="AWS Backup">
  <img src="https://img.shields.io/badge/Architecture-Multi--Region-blue" alt="Multi-Region">
  <img src="https://img.shields.io/badge/Status-Completed-success" alt="Project Status">
</p>

<p align="center">
  <img src="architecture/AWS-Multi-Region-Backup-Architecture.png" width="950" alt="AWS Backup, Disaster Recovery and Business Continuity Architecture">
  <br>
  <sub><b>Reference Architecture</b> – Mumbai Primary Region to Singapore Disaster Recovery Region</sub>
</p>

---

## 1. Project Overview

This project demonstrates an AWS Backup, Disaster Recovery (DR), and Business Continuity solution using a multi-region architecture.

The primary infrastructure is deployed in the **Mumbai Region (ap-south-1)**, while the disaster recovery environment is configured in the **Singapore Region (ap-southeast-1)**.

The solution protects important AWS resources through scheduled backups, recovery points, cross-region backup copies, and restoration activities.

The project covers compute, block storage, shared file storage, object storage, relational databases, networking, backup management, and disaster recovery validation.

### Project Objectives

- Deploy primary infrastructure in the Mumbai Region.
- Configure a secondary disaster recovery environment in Singapore.
- Protect EC2, EBS, EFS, and RDS resources using AWS Backup.
- Configure scheduled backups and retention policies.
- Copy backup recovery points across AWS Regions.
- Restore protected resources in the disaster recovery Region.
- Configure backup event notifications using Amazon SNS.
- Monitor backup activities using AWS monitoring services.
- Validate the backup and recovery workflow.

## 2. Architecture

The architecture follows a primary-to-disaster-recovery model.

### Architecture Flow

1. AWS resources operate in the Mumbai primary Region.
2. AWS Backup protects the configured resources.
3. Scheduled backup jobs create recovery points in the Mumbai backup vault.
4. Cross-region backup copy jobs transfer recovery points to the Singapore DR backup vault.
5. Resources can be restored in Singapore using the available recovery points.
6. Amazon SNS provides notifications for configured backup events.

### Detailed Architecture Diagram

```mermaid
flowchart TB
    subgraph Mumbai["Mumbai Region - Primary (ap-south-1)"]
        direction TB

        VPC1["Mumbai VPC"]
        EC2A["Mumbai EC2 Instances"]
        EBS1["Mumbai EBS Volumes"]
        EFS1["Mumbai Amazon EFS"]
        S31["Mumbai Amazon S3"]
        RDS1["Mumbai RDS MySQL"]

        BACKUP["AWS Backup"]
        VAULT1["Mumbai Backup Vault"]
        SNS["Amazon SNS Notifications"]

        VPC1 --> EC2A
        EC2A --> EBS1
        EC2A --> EFS1

        EC2A --> BACKUP
        EBS1 --> BACKUP
        EFS1 --> BACKUP
        RDS1 --> BACKUP

        BACKUP --> VAULT1
        BACKUP --> SNS
    end

    subgraph Singapore["Singapore Region - Disaster Recovery (ap-southeast-1)"]
        direction TB

        VPC2["Singapore VPC"]
        EC2B["Singapore DR EC2 Instances"]
        EBS2["Restored EBS Volume"]
        EFS2["Singapore DR EFS"]
        S32["Singapore Amazon S3"]
        RDS2["Restored RDS MySQL"]
        VAULT2["Singapore DR Backup Vault"]

        VPC2 --> EC2B
        EC2B --> EBS2
        EC2B --> EFS2
    end

    VAULT1 -->|"Cross-Region Backup Copy"| VAULT2

    VAULT2 -->|"Restore"| EC2B
    VAULT2 -->|"Restore"| EBS2
    VAULT2 -->|"Restore"| EFS2
    VAULT2 -->|"Restore"| RDS2
```

## 3. AWS Services and Technologies

| Category | AWS Services | Purpose |
|---|---|---|
| Compute | Amazon EC2 | Primary and disaster recovery compute instances |
| Block Storage | Amazon EBS | Persistent block storage and volume backups |
| Shared Storage | Amazon EFS | Shared file storage |
| Object Storage | Amazon S3 | Object storage and data protection |
| Database | Amazon RDS MySQL | Managed relational database |
| Backup | AWS Backup | Centralized backup management |
| Backup Storage | AWS Backup Vault | Recovery point storage |
| Lifecycle Management | AWS Data Lifecycle Manager | Automated EBS snapshot management |
| Networking | Amazon VPC | Network isolation |
| Network Connectivity | Internet Gateway, NAT Gateway | Network connectivity |
| Security | IAM, Security Groups | Access control and network security |
| Monitoring | Amazon CloudWatch | Backup metric monitoring |
| Notifications | Amazon SNS | Backup event notifications |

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

| Resource | Configuration |
|---|---|
| Mumbai Backup Vault | Mumbai-BCDR-Backup-Vault |
| Singapore DR Vault | Singapore-BCDR-DR-Vault |
| AWS Backup Plan | Mumbai-BCDR-Backup-Plan |
| Backup Rule | Daily-BCDR-Backup-Rule |
| EBS Lifecycle Policy | Mumbai-BCDR-EBS-Daily-Backup-Policy |
| SNS Topic | BCDR-Mumbai-Alerts |

## 5. Project Requirements and Completion

| # | Project Requirement | Status |
|---|---|---|
| 1 | Create Mumbai primary VPC and networking | Completed |
| 2 | Create Singapore disaster recovery VPC and networking | Completed |
| 3 | Deploy EC2 instances in both Regions | Completed |
| 4 | Configure EBS volumes | Completed |
| 5 | Create EFS file systems | Completed |
| 6 | Create S3 buckets in both Regions | Completed |
| 7 | Configure RDS MySQL database | Completed |
| 8 | Create AWS Backup vaults | Completed |
| 9 | Configure daily AWS Backup plan | Completed |
| 10 | Configure backup retention policies | Completed |
| 11 | Configure cross-region backup copies | Completed |
| 12 | Configure EBS lifecycle management | Completed |
| 13 | Configure Amazon SNS notifications | Completed |
| 14 | Validate recovery points and restoration activities | Completed |

## 6. Implementation Highlights

### 6.1 Networking – Multi-Region VPC Setup

Created separate VPCs in Mumbai and Singapore.

Each VPC includes:

- Two public subnets.
- Two private subnets.
- Internet Gateway.
- NAT Gateway.
- Route tables.
- Security Groups.

The networking configuration provides separate environments for the primary infrastructure and disaster recovery resources.

### 6.2 Amazon EC2 – Compute Infrastructure

Created EC2 instances in both AWS Regions.

The Mumbai instances represent the primary compute environment, while the Singapore instances provide the disaster recovery environment.

Configured the required instance networking, security groups, and access permissions.

### 6.3 Amazon EBS – Block Storage Protection

Created and attached EBS volumes to EC2 instances.

Configured the EBS lifecycle policy using AWS Data Lifecycle Manager to automate snapshot management.

Validated the available backup and restoration workflow for EBS storage.

### 6.4 Amazon EFS – Shared File Storage

Created an EFS file system in each Region.

Configured the required mount targets and network access to support shared file storage.

### 6.5 Amazon S3 – Object Storage

Created separate S3 buckets in Mumbai and Singapore.

Configured bucket security settings, including:

- S3 Block Public Access.
- Server-side encryption.
- Required bucket permissions.

### 6.6 Amazon RDS – Database Protection

Created a MySQL database in the Mumbai primary Region.

Configured the required DB subnet groups and security group access.

Configured the Singapore environment for disaster recovery database restoration.

### 6.7 AWS Backup – Centralized Backup Management

Configured AWS Backup to centrally manage backups of supported AWS resources.

**Backup Configuration**

| Setting | Configuration |
|---|---|
| Backup Plan | Mumbai-BCDR-Backup-Plan |
| Backup Rule | Daily-BCDR-Backup-Rule |
| Backup Frequency | Daily |
| Retention Period | 7 Days |
| Source Region | Mumbai |
| Destination Region | Singapore |
| Source Backup Vault | Mumbai-BCDR-Backup-Vault |
| Destination Backup Vault | Singapore-BCDR-DR-Vault |

Configured cross-region backup copying to store recovery points in the Singapore DR backup vault.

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
|---|---:|
| Completed Backup Jobs | 6 |
| Failed Backup Jobs | 0 |
| Expired Backup Jobs | 0 |
| Completed with Issues | 0 |
| Recovery Points in Mumbai Vault | 5 |
| Cross-Region Copies in Singapore Vault | 5 |

These values represent the results observed during project validation.

## 8. Monitoring and Notifications

Configured monitoring and notification capabilities for backup activities.

### Amazon CloudWatch

Inspected the following backup-related metrics:

- `NumberOfBackupJobsRunning`
- `NumberOfBackupJobsCompleted`
- `NumberOfRecoveryPointsCompleted`

Reviewed the available metrics in CloudWatch during the project.

No CloudWatch alarm was configured because the inspected metrics did not provide datapoints during the validation period.

### Amazon SNS

Created an SNS topic:

`BCDR-Mumbai-Alerts`

Configured the email subscription and confirmed the subscription.

Configured the required publishing permissions and associated notification settings with the Mumbai backup vault.

Selected relevant backup event types to receive email notifications.

## 9. Security

Implemented the following security configurations:

- Used IAM roles and permissions for AWS service access.
- Configured Security Groups to control network traffic.
- Used private subnets for private resources where applicable.
- Enabled encryption for EBS, EFS, and RDS.
- Enabled S3 Block Public Access.
- Configured S3 server-side encryption.
- Used SSH key pairs for secure EC2 access.
- Avoided uploading private keys and credentials to GitHub.
- Masked AWS account IDs in project screenshots.

## 10. Recovery Objectives

The project is designed to support business continuity through scheduled backups and cross-region recovery points.

| Objective | Description |
|---|---|
| RPO | Depends on the configured daily backup schedule and latest available recovery point. |
| RTO | Depends on restoration time, resource configuration, and application validation. |
| Backup Retention | 7 Days |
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

## 12. Repository Structure

```text
AWS-Backup-Disaster-Recovery/
│
├── architecture/
│   └── AWS-Multi-Region-Backup-Architecture.png
│
├── documentation/
│   └── monitoring-and-alerting.md
│
├── screenshots/
│   ├── Mumbai/
│   └── Singapore/
│
├── scripts/
│
└── README.md
```

## 13. Author

**Sohan Dinakar** - AWS Cloud & DevOps Engineer | Pune, India

[LinkedIn](https://www.linkedin.com/in/sohan-dinakar-15b1662a9/) | [GitHub](https://github.com/sohandinakar)

*Account IDs in screenshots are masked.*