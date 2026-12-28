<div align="center">

# AWS Backup, Disaster Recovery & Business Continuity

### Multi-Region Architecture | Mumbai (Primary) → Singapore (Disaster Recovery)

<p>
  <img src="https://img.shields.io/badge/Cloud-AWS-orange?logo=amazonaws&logoColor=white" alt="AWS">
  <img src="https://img.shields.io/badge/Region-Mumbai%20(ap--south--1)-blue" alt="Mumbai">
  <img src="https://img.shields.io/badge/DR%20Region-Singapore%20(ap--southeast--1)-green" alt="Singapore">
  <img src="https://img.shields.io/badge/Project-Hands--On%20Lab-purple" alt="Hands-on project">
</p>

**A hands-on project demonstrating data protection, backup automation, cross-Region recovery and application restoration on AWS.**

</div>

---

<table>
  <tr>
    <td align="center" width="50%">
      <h3>Primary Environment</h3>
      <strong>Mumbai, India</strong><br>
      <code>ap-south-1</code><br>
      <sub>Application and primary AWS resources</sub>
    </td>
    <td align="center" width="50%">
      <h3>Disaster Recovery Environment</h3>
      <strong>Singapore</strong><br>
      <code>ap-southeast-1</code><br>
      <sub>Recovery infrastructure and replicated data</sub>
    </td>
  </tr>
</table>

## 1. Project Overview

This project implements a multi-Region backup and disaster recovery solution using AWS services. The Mumbai Region hosts the primary application and business resources, while the Singapore Region provides a recovery environment for restoring application infrastructure and data.

The project demonstrates protection and recovery across the following layers:

| Layer | AWS service | What this project demonstrates |
|---|---|---|
| Compute | Amazon EC2, Amazon Machine Image (AMI) | Application hosting, AMI creation and cross-Region recovery |
| Block storage | Amazon EBS | Encrypted data volumes, snapshots and volume restoration |
| Shared file storage | Amazon EFS | Shared file access across EC2 instances |
| Object storage | Amazon S3 | Business data, versioning, replication and lifecycle management |
| Relational database | Amazon RDS for MySQL | Database snapshots, cross-Region snapshot copy and restore |
| Backup | AWS Backup, Data Lifecycle Manager | Backup plans, backup vaults, retention and snapshot automation |
| Networking | Amazon VPC | Multi-Region VPCs, subnets, route tables and security groups |
| Notifications | Amazon SNS | AWS Backup event notifications |

## 2. Architecture

The architecture below shows the primary environment in Mumbai and the disaster recovery environment in Singapore. It also shows the main data-protection and recovery paths used in the project.

```mermaid
flowchart LR
  subgraph MUM["Primary Region - Mumbai (ap-south-1) | VPC 10.0.0.0/16"]
    direction TB

    subgraph AZM["Mumbai Network"]
      direction LR
      PUB1["Public Subnet<br/>10.0.1.0/24"]
      PUB2["Public Subnet<br/>10.0.2.0/24"]
      PRI1["Private Subnet<br/>10.0.11.0/24"]
      PRI2["Private Subnet<br/>10.0.12.0/24"]
    end

    EC2A["EC2 Instance<br/>BCDR-Mumbai-EC2<br/>Apache"]
    EC2B["EC2 Instance<br/>BCDR-Mumbai-EC2-02<br/>Apache"]
    EBS[("EBS Volume<br/>Mumbai-BCDR-Data-Volume")]
    EFS[("Amazon EFS<br/>Mumbai-BCDR-Shared-EFS")]
    RDS[("RDS MySQL<br/>BCDR-Mumbai-MySQL")]
    S3M[("S3 Bucket<br/>sohan-bcdr-mumbai-2026")]
    DLM["Data Lifecycle Manager<br/>Daily EBS Snapshots"]
    BK["AWS Backup<br/>Mumbai-BCDR-Backup-Plan<br/>Mumbai-BCDR-Backup-Vault"]
    SNS["Amazon SNS<br/>BCDR-Mumbai-Alerts"]

    EC2A --- EBS
    EC2A --- EFS
    EC2B --- EFS
    PRI1 --- RDS
    PRI2 --- RDS
    EBS --> DLM
    EC2A --> BK
    EC2B --> BK
    EBS --> BK
    EFS --> BK
    RDS --> BK
    BK --> SNS
  end

  subgraph SIN["DR Region - Singapore (ap-southeast-1) | VPC 10.1.0.0/16"]
    direction TB

    subgraph AZS["Singapore Network"]
      direction LR
      SPUB1["Public Subnet<br/>10.1.1.0/24"]
      SPUB2["Public Subnet<br/>10.1.2.0/24"]
      SPRI1["Private Subnet<br/>10.1.11.0/24"]
      SPRI2["Private Subnet<br/>10.1.12.0/24"]
    end

    EC2R["DR EC2 Instance<br/>BCDR-Singapore-EC2<br/>Apache"]
    EC2R2["DR EC2 Instance<br/>BCDR-Singapore-EC2-02<br/>Apache"]
    EBSR[("Restored EBS Volume<br/>Singapore-BCDR-Restored-Data-Volume")]
    EFSR[("Amazon EFS<br/>Singapore-BCDR-DR-EFS")]
    RDSR[("Restored RDS MySQL<br/>BCDR-Singapore-Restore-MySQL")]
    S3S[("S3 Bucket<br/>sohan-bcdr-singapore-2026")]
    AMI["Copied EC2 AMI"]
    SVAULT["AWS Backup DR Vault<br/>Singapore-BCDR-DR-Vault"]

    EC2R --- EBSR
    EC2R --- EFSR
    EC2R2 --- EFSR
    SPRI1 --- RDSR
    SPRI2 --- RDSR
    AMI --> EC2R
  end

  S3M -- "Cross-Region Replication" --> S3S
  BK -- "Cross-Region Backup Copy" --> SVAULT
  EC2A -- "AMI Copy" --> AMI
  RDS -- "Snapshot Copy and Restore" --> RDSR
  DLM -- "Snapshot Recovery" --> EBSR
```

<table>
  <tr>
    <td><strong>Primary Region</strong><br>Mumbai (<code>ap-south-1</code>)</td>
    <td align="center">Cross-Region protection<br>and recovery</td>
    <td><strong>DR Region</strong><br>Singapore (<code>ap-southeast-1</code>)</td>
  </tr>
</table>

**Architecture note:** The diagram is maintained as Mermaid code in this README and is rendered by GitHub. It is a project-level view of the implemented services and recovery paths.

## 3. AWS Services and Technologies

| Category | Services / technologies | Purpose |
|---|---|---|
| Compute | Amazon EC2, AMI | Host the Apache application and provide a recovery image |
| Storage | Amazon EBS, Amazon EFS, Amazon S3 | Block, shared file and object storage |
| Database | Amazon RDS for MySQL | Store and recover relational business records |
| Backup | AWS Backup, Data Lifecycle Manager | Schedule backups, manage retention and copy recovery points |
| Networking | Amazon VPC, subnets, route tables, Internet Gateway, NAT Gateway | Build isolated network environments in both Regions |
| Security | IAM, security groups, encryption | Control access and protect stored data |
| Monitoring | Amazon CloudWatch | Inspect AWS Backup metrics |
| Notifications | Amazon SNS | Receive backup, copy and restore event notifications |
| Operating system / web server | Linux, Apache HTTP Server | Run the application on EC2 |

## 4. AWS Resource Inventory

The following table summarizes the resources used in the lab.

| Resource | Mumbai — Primary | Singapore — DR |
|---|---|---|
| Region | `ap-south-1` | `ap-southeast-1` |
| VPC | `BCDR-Mumbai-VPC` — `10.0.0.0/16` | `BCDR-Singapore-VPC` — `10.1.0.0/16` |
| Public subnets | `10.0.1.0/24`, `10.0.2.0/24` | `10.1.1.0/24`, `10.1.2.0/24` |
| Private subnets | `10.0.11.0/24`, `10.0.12.0/24` | `10.1.11.0/24`, `10.1.12.0/24` |
| EC2 | `BCDR-Mumbai-EC2`, `BCDR-Mumbai-EC2-02` | `BCDR-Singapore-EC2`, `BCDR-Singapore-EC2-02` |
| Web server | Apache HTTP Server | Apache HTTP Server |
| EBS | `Mumbai-BCDR-Data-Volume` | `Singapore-BCDR-Restored-Data-Volume` |
| EFS | `Mumbai-BCDR-Shared-EFS` | `Singapore-BCDR-DR-EFS` |
| S3 | `sohan-bcdr-mumbai-2026` | `sohan-bcdr-singapore-2026` |
| RDS | `BCDR-Mumbai-MySQL` | `BCDR-Singapore-Restore-MySQL` |
| AWS Backup vault | `Mumbai-BCDR-Backup-Vault` | `Singapore-BCDR-DR-Vault` |
| Backup plan | `Mumbai-BCDR-Backup-Plan` | Cross-Region recovery copies |
| DLM policy | `Mumbai-BCDR-EBS-Daily-Backup-Policy` | Copied snapshot recovery |
| SNS topic | `BCDR-Mumbai-Alerts` | Not configured |

## 5. Project Requirements and Completion

| No. | Requirement | Status |
|---:|---|---|
| 1 | Deploy an application on EC2 | Completed |
| 2 | Attach EBS volumes to EC2 | Completed |
| 3 | Create EFS and mount it on multiple EC2 instances | Completed |
| 4 | Store business files in S3 | Completed |
| 5 | Deploy an RDS MySQL database | Completed |
| 6 | Configure automated EBS snapshots | Completed |
| 7 | Create EC2 AMIs | Completed |
| 8 | Configure AWS Backup plans and vaults | Completed |
| 9 | Configure backup retention | Completed |
| 10 | Enable S3 versioning and lifecycle management | Completed |
| 11 | Configure cross-Region backup copies | Completed |
| 12 | Recover application infrastructure in Singapore | Recovery verified |
| 13 | Restore RDS from a snapshot | Completed |
| 14 | Monitor backup and recovery using CloudWatch and SNS | Partially implemented — AWS Backup metrics were inspected, but no CloudWatch alarm was created; SNS notifications were configured |

## 6. Implementation Details

### 6.1 Multi-Region Networking

- Created separate VPCs in Mumbai and Singapore.
- Configured public and private subnets across Availability Zones.
- Created Internet Gateways and public/private route tables.
- Configured NAT Gateways for private-subnet outbound connectivity.
- Configured security groups to control access to the application and supporting services.

### 6.2 EC2 Application Deployment and Recovery

- Launched two EC2 instances in Mumbai.
- Installed and configured Apache HTTP Server.
- Hosted the project web application.
- Created an AMI from the primary web server.
- Copied the AMI to Singapore.
- Launched the recovery application in Singapore from the copied AMI.
- Verified that the Apache application was accessible in the DR Region.

### 6.3 EBS Backup and Recovery

- Created an encrypted 10 GiB gp3 EBS data volume.
- Attached and mounted the volume on the Mumbai EC2 instance.
- Created a manual EBS snapshot.
- Configured a daily automated snapshot policy using Data Lifecycle Manager.
- Copied the snapshot to Singapore.
- Created and attached a restored EBS volume in Singapore.
- Mounted the restored XFS file system and verified the recovered data.

### 6.4 EFS Shared Storage

- Created encrypted EFS file systems in Mumbai and Singapore.
- Configured mount targets in the required subnets.
- Configured NFS security group access.
- Mounted EFS on multiple EC2 instances.
- Verified shared file access from the instances.

### 6.5 S3 Versioning, Replication and Lifecycle

- Created the Mumbai and Singapore S3 buckets.
- Enabled S3 versioning.
- Uploaded business data to the primary bucket.
- Configured Cross-Region Replication from Mumbai to Singapore.
- Verified replicated objects in the Singapore bucket.
- Configured lifecycle transitions to S3 Standard-IA after 30 days.

### 6.6 RDS MySQL Backup and Recovery

- Deployed `BCDR-Mumbai-MySQL` in private subnets.
- Created a `business_records` table.
- Inserted and verified sample business records.
- Created a manual RDS snapshot.
- Copied the snapshot to Singapore.
- Restored the database as `BCDR-Singapore-Restore-MySQL`.
- Connected from the Singapore EC2 instance.
- Verified the restored database records.

### 6.7 AWS Backup Configuration

Configured the following resources:

| Setting | Configuration |
|---|---|
| Mumbai backup vault | `Mumbai-BCDR-Backup-Vault` |
| Singapore backup vault | `Singapore-BCDR-DR-Vault` |
| Backup plan | `Mumbai-BCDR-Backup-Plan` |
| Backup rule | `Daily-BCDR-Backup-Rule` |
| Backup frequency | Daily |
| Recovery point retention | 7 days |
| Protected resources | EC2, EBS, EFS and RDS |
| Cross-Region copy destination | Singapore DR vault |

The lab verification recorded five completed recovery points in the Mumbai backup vault and five completed cross-Region recovery points in the Singapore DR vault.

## 7. Disaster Recovery Validation

The project includes recovery tests to verify that protected resources can be restored in the DR Region.

| Component | Recovery activity | Result |
|---|---|---|
| EC2 | Launched a Singapore EC2 instance from the copied AMI | Verified |
| Apache | Checked the application in the Singapore Region | Verified |
| EBS | Restored and mounted the copied EBS snapshot | Verified |
| EFS | Checked shared storage access from multiple EC2 instances | Verified |
| S3 | Checked replicated objects in the Singapore bucket | Verified |
| RDS | Restored the MySQL snapshot and queried business records | Verified |
| AWS Backup | Checked cross-Region recovery points | Verified |

## 8. Monitoring and Notifications

### AWS Backup

The AWS Backup dashboard was reviewed during project validation.

| Job metric | Observed result |
|---|---:|
| Completed jobs | 6 |
| Failed jobs | 0 |
| Expired jobs | 0 |
| Completed jobs with issues | 0 |

Completed recovery points were also verified in both backup vaults.

### Amazon CloudWatch

The following AWS Backup metrics were inspected:

- `NumberOfBackupJobsRunning`
- `NumberOfBackupJobsCompleted`
- `NumberOfRecoveryPointsCompleted`

No datapoints were available for these metrics during testing. Therefore, a CloudWatch alarm was not created.

### Amazon SNS

The SNS topic `BCDR-Mumbai-Alerts` was created in `ap-south-1`.

- Email subscription was confirmed.
- AWS Backup publishing permissions were configured.
- The topic was associated with `Mumbai-BCDR-Backup-Vault`.
- Backup, copy and restore notification event types were configured.

Detailed notes are available in [Monitoring and Alerting](documentation/monitoring-and-alerting.md).

## 9. Security

Security measures implemented in the lab include:

- Encrypted EBS volumes.
- Encrypted EFS file systems.
- Encrypted RDS database storage.
- Amazon S3 Block Public Access.
- S3 server-side encryption.
- IAM roles for AWS Backup and S3 replication.
- Security groups controlling SSH, HTTP, HTTPS, MySQL and NFS access.
- Private AWS key files excluded from Git tracking.

**Repository safety:** AWS private key files (`.pem` and `.ppk`) and local AWS credential files are excluded through `.gitignore`. Account IDs and sensitive information in screenshots are masked.

## 10. Recovery Objectives

The following values are design targets for this lab, not measured recovery guarantees or AWS service-level commitments.

| Component | Protection method | Target RPO | Target RTO |
|---|---|---|---|
| EC2 | AMI copied to Singapore | Time of latest AMI | 10–15 minutes |
| EBS | Daily snapshots and AWS Backup | Up to 24 hours | Approximately 10 minutes |
| EFS | AWS Backup protection | Depends on backup frequency | Approximately 15–30 minutes |
| S3 | Versioning and Cross-Region Replication | Depends on replication lag | Access through replica bucket |
| RDS | Snapshot copy and restore | Time of latest snapshot | Approximately 15–30 minutes |

Actual RPO and RTO depend on backup frequency, resource size, service availability and the recovery steps required. These targets were not measured through formal recovery-time testing.

## 11. Cost Control and Cleanup

AWS resources can continue to incur charges even when they are not actively used. Review the resources created in both Regions before leaving the lab environment.

Check resources such as:

- EC2 instances and related AMIs.
- RDS databases and snapshots.
- NAT Gateways.
- EFS file systems and mount targets.
- EBS volumes and snapshots.
- AWS Backup recovery points and backup vaults.
- S3 buckets, object versions and replication configuration.

Keep any required project evidence before deleting resources. Follow the cleanup process carefully so that required backups or project evidence are not removed unintentionally.

## 12. Repository Structure

```text
AWS-Backup-Disaster-Recovery/
│
├── architecture/
│   └── .gitkeep
│
├── documentation/
│   └── monitoring-and-alerting.md
│
├── screenshots/
│   ├── 01-BCDR-Mumbai-VPC-Created.png
│   ├── ...
│   └── 67-BCDR-Mumbai-SNS-Email-Subscription-Confirmed.png
│
├── .gitignore
├── business-data.txt
├── replication-test.txt
└── README.md
```

The `screenshots/` directory contains the numbered, masked implementation and verification evidence. The architecture diagram is maintained in Mermaid format in this README. Private key files are kept locally and excluded from Git.

## 13. Author

<table>
  <tr>
    <td>
      <strong>Sohan Dinakar</strong><br>
      AWS Cloud & DevOps Learner<br>
      Pune, India
    </td>
  </tr>
  <tr>
    <td>
      <strong>GitHub:</strong>
      <a href="https://github.com/sohandinakar">github.com/sohandinakar</a>
    </td>
  </tr>
</table>

---

<div align="center">

**Built as a hands-on AWS Cloud and Disaster Recovery learning project.**

</div>
