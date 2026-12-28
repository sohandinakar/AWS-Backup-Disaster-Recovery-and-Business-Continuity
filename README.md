# AWS Backup, Disaster Recovery & Business Continuity (Multi-Region)

A hands-on AWS project demonstrating business data protection, backup
automation, cross-Region disaster recovery and application recovery.

**Primary Region:** Mumbai (`ap-south-1`)\
**Disaster Recovery Region:** Singapore (`ap-southeast-1`)

------------------------------------------------------------------------

## 1. Project Overview

This project implements an AWS Backup and Disaster Recovery solution
across two AWS Regions.

The Mumbai Region hosts the primary application and business resources.
The Singapore Region provides a disaster recovery environment with
replicated S3 objects, copied AMIs and backup recovery points, restored
EBS storage, and a restored RDS MySQL database.

The project demonstrates protection and recovery for:

-   EC2 application servers
-   EBS block storage
-   EFS shared file storage
-   S3 business data
-   RDS MySQL databases
-   AWS Backup recovery points

## 2. Architecture

### AWS Backup, Disaster Recovery and Business Continuity Architecture

**Mumbai (Primary) → Singapore (Disaster Recovery)**

The following architecture diagram illustrates the main services and
recovery flow implemented in this project.

``` mermaid
flowchart TB
    subgraph M["Mumbai Region - Primary (ap-south-1)"]
        direction TB
        MVPC["BCDR-Mumbai-VPC"]
        MEC2["EC2 Application Servers<br/>Apache Web Application"]
        MEBS["Encrypted EBS<br/>10 GiB Data Volume"]
        MEFS["Mumbai Shared EFS"]
        MS3["S3 Bucket<br/>sohan-bcdr-mumbai-2026"]
        MRDS["RDS MySQL<br/>BCDR-Mumbai-MySQL"]
        MBACK["AWS Backup<br/>Mumbai Backup Vault"]
        MDLM["Data Lifecycle Manager<br/>Daily EBS Snapshots"]
        MSNS["SNS Topic<br/>BCDR-Mumbai-Alerts"]

        MVPC --> MEC2
        MEC2 --> MEBS
        MEC2 --> MEFS
        MEC2 --> MRDS
        MEC2 --> MS3
        MEC2 --> MBACK
        MEBS --> MDLM
        MRDS --> MBACK
        MEFS --> MBACK
        MEC2 --> MBACK
        MBACK --> MSNS
    end

    subgraph S["Singapore Region - Disaster Recovery (ap-southeast-1)"]
        direction TB
        SVPC["BCDR-Singapore-VPC"]
        SEC2["Recovered EC2<br/>Apache Web Application"]
        SEBS["Restored EBS Volume"]
        SEFS["Singapore DR EFS"]
        SS3["S3 Replica Bucket<br/>sohan-bcdr-singapore-2026"]
        SRDS["Restored RDS MySQL"]
        SBACK["Singapore DR Backup Vault"]

        SVPC --> SEC2
        SEC2 --> SEBS
        SEC2 --> SEFS
        SEC2 --> SRDS
    end

    MS3 -->|"S3 Cross-Region Replication"| SS3
    MDLM -->|"Copied EBS Snapshot"| SEBS
    MEC2 -->|"AMI Copy and Recovery"| SEC2
    MRDS -->|"RDS Snapshot Copy and Restore"| SRDS
    MBACK -->|"Cross-Region Backup Copy"| SBACK
```

**Architecture note:** The diagram represents the implemented primary
and disaster recovery services. It is a GitHub-rendered Mermaid diagram,
so it does not require a separate architecture image file.

## 3. AWS Services Used

  -----------------------------------------------------------------------
  Category                AWS Services            Purpose
  ----------------------- ----------------------- -----------------------
  Compute                 Amazon EC2, AMI         Apache application
                                                  hosting and recovery

  Block Storage           Amazon EBS              Encrypted data volumes
                                                  and snapshots

  Shared Storage          Amazon EFS              Shared file access
                                                  across EC2 instances

  Object Storage          Amazon S3               Business data,
                                                  versioning and
                                                  replication

  Database                Amazon RDS MySQL        Relational database and
                                                  snapshot recovery

  Backup                  AWS Backup              Backup plans, vaults
                                                  and recovery points

  Automation              Data Lifecycle Manager  Automated EBS snapshots

  Networking              VPC, Subnets, Route     Multi-Region networking
                          Tables, IGW, NAT        
                          Gateway                 

  Security                IAM, KMS, Security      Access control and
                          Groups                  encryption

  Monitoring              Amazon CloudWatch       Backup metric
                                                  inspection

  Notifications           Amazon SNS              Backup, copy and
                                                  restore notifications
  -----------------------------------------------------------------------

## 4. Resource Inventory

  ---------------------------------------------------------------------------------------------------
  Resource                Mumbai - Primary                      Singapore - DR
  ----------------------- ------------------------------------- -------------------------------------
  VPC                     BCDR-Mumbai-VPC (`10.0.0.0/16`)       BCDR-Singapore-VPC (`10.1.0.0/16`)

  Public Subnets          `10.0.1.0/24`, `10.0.2.0/24`          `10.1.1.0/24`, `10.1.2.0/24`

  Private Subnets         `10.0.11.0/24`, `10.0.12.0/24`        `10.1.11.0/24`, `10.1.12.0/24`

  EC2                     BCDR-Mumbai-EC2, BCDR-Mumbai-EC2-02   BCDR-Singapore-EC2,
                                                                BCDR-Singapore-EC2-02

  Application             Apache                                Apache

  EBS                     Mumbai-BCDR-Data-Volume               Singapore-BCDR-Restored-Data-Volume

  EFS                     Mumbai-BCDR-Shared-EFS                Singapore-BCDR-DR-EFS

  S3                      sohan-bcdr-mumbai-2026                sohan-bcdr-singapore-2026

  RDS                     BCDR-Mumbai-MySQL                     BCDR-Singapore-Restore-MySQL

  Backup Vault            Mumbai-BCDR-Backup-Vault              Singapore-BCDR-DR-Vault

  Backup Plan             Mumbai-BCDR-Backup-Plan               Cross-Region recovery copies

  DLM Policy              Mumbai-BCDR-EBS-Daily-Backup-Policy   Copied snapshot recovery

  SNS                     BCDR-Mumbai-Alerts                    Not configured
  ---------------------------------------------------------------------------------------------------

## 5. Project Requirements Checklist

  ------------------------------------------------------------------------
                           No. Project Requirement   Status
  ---------------------------- --------------------- ---------------------
                             1 Deploy an application Completed
                               on EC2                

                             2 Attach EBS volumes to Completed
                               EC2                   

                             3 Create EFS and mount  Completed
                               on multiple EC2       
                               instances             

                             4 Store important files Completed
                               in S3                 

                             5 Deploy RDS MySQL      Completed
                               database              

                             6 Configure automated   Completed
                               EBS snapshots         

                             7 Create EC2 AMIs       Completed

                             8 Configure AWS Backup  Completed
                               plans and vaults      

                             9 Configure backup      Completed
                               retention             

                            10 Enable S3 versioning  Completed
                               and lifecycle         

                            11 Configure             Completed
                               cross-Region backup   
                               copies                

                            12 Recover application   Recovery verified
                               infrastructure in     
                               Singapore             

                            13 Restore RDS from      Completed
                               snapshot              

                            14 Monitor backup and    Partially implemented
                               recovery using        
                               CloudWatch and SNS    
  ------------------------------------------------------------------------

## 6. Implementation Highlights

### 6.1 Multi-Region Networking

Created separate VPCs in Mumbai and Singapore.

Each VPC contains: - Two public subnets across two Availability Zones. -
Two private subnets across two Availability Zones. - Internet Gateway. -
Public and private route tables. - NAT Gateway for private subnet
outbound connectivity. - Security groups controlling network access.

### 6.2 EC2 Application Deployment

-   Launched two EC2 instances in Mumbai.
-   Installed and configured Apache HTTP Server.
-   Hosted the BCDR web application.
-   Created an AMI of the primary web server.
-   Copied the AMI to Singapore.
-   Launched the Singapore recovery application from the copied AMI.
-   Verified the Apache application in the Singapore Region.

### 6.3 EBS Backup and Recovery

-   Created an encrypted 10 GiB gp3 EBS data volume.
-   Attached and mounted the volume on the Mumbai EC2 instance.
-   Created a manual EBS snapshot.
-   Configured a daily automated snapshot policy using Data Lifecycle
    Manager.
-   Copied the snapshot to Singapore.
-   Created and attached a restored EBS volume in Singapore.
-   Mounted the restored XFS file system and verified recovery.

### 6.4 EFS Shared Storage

-   Created encrypted EFS file systems in Mumbai and Singapore.
-   Configured mount targets in private subnets.
-   Configured NFS security group access.
-   Mounted EFS on multiple EC2 instances.
-   Verified shared file access from the instances.

### 6.5 S3 Versioning and Cross-Region Replication

-   Created Mumbai and Singapore S3 buckets.
-   Enabled S3 versioning.
-   Uploaded business data.
-   Verified multiple object versions.
-   Configured Cross-Region Replication from Mumbai to Singapore.
-   Verified replicated objects in the Singapore bucket.
-   Configured lifecycle transitions to S3 Standard-IA after 30 days.

### 6.6 RDS MySQL Backup and Recovery

-   Deployed `BCDR-Mumbai-MySQL` in private subnets.
-   Created a `business_records` table.
-   Inserted and verified sample business records.
-   Created a manual RDS snapshot.
-   Copied the snapshot to Singapore.
-   Restored the database as `BCDR-Singapore-Restore-MySQL`.
-   Connected from the Singapore EC2 instance.
-   Verified the restored database records.

### 6.7 AWS Backup Configuration

Created: - Mumbai backup vault: `Mumbai-BCDR-Backup-Vault` - Singapore
backup vault: `Singapore-BCDR-DR-Vault` - Backup plan:
`Mumbai-BCDR-Backup-Plan` - Backup rule: `Daily-BCDR-Backup-Rule`

Configured: - Daily backups. - Seven-day recovery-point retention. -
Resource assignments for EC2, EBS, EFS and RDS. - Cross-Region copies to
Singapore.

Verified five completed recovery points in the Mumbai backup vault and
five completed cross-Region recovery points in the Singapore DR vault.

## 7. Disaster Recovery Validation

The following recovery activities were performed and verified:

  -----------------------------------------------------------------------
  Component               Recovery Activity       Result
  ----------------------- ----------------------- -----------------------
  EC2                     Launched Singapore EC2  Verified
                          from copied AMI         

  Apache                  Checked the Singapore   Verified
                          recovery application    

  EBS                     Restored and mounted    Verified
                          copied EBS snapshot     

  EFS                     Verified shared storage Verified
                          access from multiple    
                          EC2 instances           

  S3                      Verified replicated     Verified
                          objects in Singapore    

  RDS                     Restored MySQL snapshot Verified
                          and queried business    
                          records                 

  AWS Backup              Checked cross-Region    Verified
                          recovery points         
  -----------------------------------------------------------------------

## 8. Monitoring and Alerting

### AWS Backup Monitoring

Reviewed AWS Backup Dashboard results:

-   Completed jobs: 6
-   Failed jobs: 0
-   Expired jobs: 0
-   Completed jobs with issues: 0

Also verified completed recovery points in both backup vaults.

### Amazon CloudWatch

Inspected AWS Backup metrics, including:

-   NumberOfBackupJobsRunning
-   NumberOfBackupJobsCompleted
-   NumberOfRecoveryPointsCompleted

No datapoints were available for these metrics during testing.
Therefore, no CloudWatch alarm was created.

### Amazon SNS

Created the SNS topic:

`BCDR-Mumbai-Alerts`

-   Region: `ap-south-1`
-   Email subscription: Confirmed.
-   Connected to `Mumbai-BCDR-Backup-Vault`.
-   AWS Backup publishing permission configured.

Notification events:

-   BACKUP_JOB_COMPLETED
-   BACKUP_JOB_FAILED
-   COPY_JOB_SUCCESSFUL
-   COPY_JOB_FAILED
-   RESTORE_JOB_COMPLETED
-   RESTORE_JOB_FAILED

The notification configuration was verified using the AWS CLI.

Detailed documentation: [Monitoring and
Alerting](documentation/monitoring-and-alerting.md)

## 9. Security

Security configurations implemented:

-   Encrypted EBS volumes.
-   Encrypted EFS file systems.
-   Encrypted RDS databases.
-   S3 Block Public Access.
-   S3 server-side encryption.
-   IAM roles for AWS Backup and S3 replication.
-   Security groups controlling SSH, HTTP, HTTPS, MySQL and NFS access.
-   Private key files excluded from Git tracking.

## 10. Recovery Objectives

The following are design targets, not measured recovery guarantees.

  -----------------------------------------------------------------------
  Component         Protection Method Target RPO        Target RTO
  ----------------- ----------------- ----------------- -----------------
  EC2               AMI copied to     Time of latest    10--15 minutes
                    Singapore         AMI               

  EBS               Daily snapshots   Up to 24 hours    Approximately 10
                    and AWS Backup                      minutes

  EFS               AWS Backup        Depends on backup Approximately
                    automatic         frequency         15--30 minutes
                    protection                          

  S3                Versioning and    Replication lag   Access through
                    Cross-Region                        replica bucket
                    Replication                         

  RDS               Snapshot copy and Time of latest    Approximately
                    restore           snapshot          15--30 minutes
  -----------------------------------------------------------------------

These targets are illustrative estimates for the lab environment and
were not measured through formal recovery-time testing.

## 11. Cost Control and Cleanup

AWS resources such as EC2, RDS, NAT Gateways, EFS, EBS volumes,
snapshots and backup storage may incur charges.

After completing the project and preserving the required documentation
and screenshots, review and clean up resources that are no longer
needed.

## 12. Repository Structure

``` text
AWS-Backup-Disaster-Recovery/
|
|-- architecture/
|   |-- (architecture diagram can be exported here)
|
|-- documentation/
|   |-- monitoring-and-alerting.md
|
|-- screenshots/
|   |-- 01-BCDR-Mumbai-VPC-Created.png
|   |-- ...
|   |-- 67-BCDR-Mumbai-SNS-Email-Subscription-Confirmed.png
|
|-- keys/                 (Excluded from Git)
|-- .gitignore
|-- README.md
```

The screenshots folder contains the numbered implementation and
verification evidence for the project.

## 13. Screenshot Evidence

The following links open the corresponding masked implementation
screenshots stored in the `screenshots/` folder.

### Mumbai networking and EC2

-   [01-BCDR-Mumbai-VPC-Created.png](screenshots/01-BCDR-Mumbai-VPC-Created.png)
-   [02-BCDR-Mumbai-Subnets-Created.png](screenshots/02-BCDR-Mumbai-Subnets-Created.png)
-   [03-BCDR-Mumbai-IGW-Created.png](screenshots/03-BCDR-Mumbai-IGW-Created.png)
-   [04-BCDR-Mumbai-Public-Route-Table.png](screenshots/04-BCDR-Mumbai-Public-Route-Table.png)
-   [05-BCDR-Mumbai-Private-Route-Table.png](screenshots/05-BCDR-Mumbai-Private-Route-Table.png)
-   [06-BCDR-Mumbai-NAT-Gateway-Created.png](screenshots/06-BCDR-Mumbai-NAT-Gateway-Created.png)
-   [07-BCDR-Mumbai-Private-Route-Table-Updated.png](screenshots/07-BCDR-Mumbai-Private-Route-Table-Updated.png)
-   [08-BCDR-Mumbai-Public-Subnet-IP-Settings.png](screenshots/08-BCDR-Mumbai-Public-Subnet-IP-Settings.png)
-   [09-BCDR-Mumbai-Security-Group-Created.png](screenshots/09-BCDR-Mumbai-Security-Group-Created.png)
-   [10-BCDR-Mumbai-Key-Pair-Created.png](screenshots/10-BCDR-Mumbai-Key-Pair-Created.png)
-   [11-BCDR-Mumbai-EC2-Launched.png](screenshots/11-BCDR-Mumbai-EC2-Launched.png)
-   [12-BCDR-Mumbai-EC2-SSH-Connection.png](screenshots/12-BCDR-Mumbai-EC2-SSH-Connection.png)
-   [13-BCDR-Mumbai-Apache-Web-Application.png](screenshots/13-BCDR-Mumbai-Apache-Web-Application.png)
-   [14-BCDR-Mumbai-EC2-02-Launched.png](screenshots/14-BCDR-Mumbai-EC2-02-Launched.png)

### Mumbai storage, S3 and RDS

-   [15-Mumbai-BCDR-Encrypted-EBS-Volume.png](screenshots/15-Mumbai-BCDR-Encrypted-EBS-Volume.png)
-   [16-Mumbai-BCDR-EBS-Volume-Attached.png](screenshots/16-Mumbai-BCDR-EBS-Volume-Attached.png)
-   [17-Mumbai-BCDR-EBS-Volume-Mounted.png](screenshots/17-Mumbai-BCDR-EBS-Volume-Mounted.png)
-   [18-Mumbai-BCDR-EFS-Mounted-Primary-EC2.png](screenshots/18-Mumbai-BCDR-EFS-Mounted-Primary-EC2.png)
-   [19-Mumbai-BCDR-EFS-Shared-Storage-Verified.png](screenshots/19-Mumbai-BCDR-EFS-Shared-Storage-Verified.png)
-   [20-Mumbai-BCDR-S3-Bucket-Created.png](screenshots/20-Mumbai-BCDR-S3-Bucket-Created.png)
-   [21-Mumbai-BCDR-S3-Business-Data-Uploaded.png](screenshots/21-Mumbai-BCDR-S3-Business-Data-Uploaded.png)
-   [22-Mumbai-BCDR-S3-Versioning-Enabled.png](screenshots/22-Mumbai-BCDR-S3-Versioning-Enabled.png)
-   [23-Singapore-BCDR-S3-Bucket-Created.png](screenshots/23-Singapore-BCDR-S3-Bucket-Created.png)
-   [24-Mumbai-BCDR-S3-Replication-Rule-Created.png](screenshots/24-Mumbai-BCDR-S3-Replication-Rule-Created.png)
-   [25-Singapore-BCDR-S3-Replication-Test-Verified.png](screenshots/25-Singapore-BCDR-S3-Replication-Test-Verified.png)
-   [26-Mumbai-BCDR-S3-Lifecycle-Rule-Created.png](screenshots/26-Mumbai-BCDR-S3-Lifecycle-Rule-Created.png)
-   [27-Mumbai-BCDR-RDS-DB-Subnet-Group-Created.png](screenshots/27-Mumbai-BCDR-RDS-DB-Subnet-Group-Created.png)
-   [28-Mumbai-BCDR-RDS-MySQL-Security-Group-Rule.png](screenshots/28-Mumbai-BCDR-RDS-MySQL-Security-Group-Rule.png)
-   [29-Mumbai-BCDR-MySQL-Database-Created.png](screenshots/29-Mumbai-BCDR-MySQL-Database-Created.png)
-   [30-Mumbai-BCDR-RDS-Sample-Records-Verified.png](screenshots/30-Mumbai-BCDR-RDS-Sample-Records-Verified.png)

### Mumbai backup configuration

-   [31-Mumbai-BCDR-EBS-Manual-Snapshot-Created.png](screenshots/31-Mumbai-BCDR-EBS-Manual-Snapshot-Created.png)
-   [32-Mumbai-BCDR-EBS-DLM-Automated-Backup-Policy.png](screenshots/32-Mumbai-BCDR-EBS-DLM-Automated-Backup-Policy.png)
-   [33-Mumbai-BCDR-EC2-AMI-Created.png](screenshots/33-Mumbai-BCDR-EC2-AMI-Created.png)
-   [34-Singapore-BCDR-WebServer-AMI-Copied.png](screenshots/34-Singapore-BCDR-WebServer-AMI-Copied.png)
-   [35-Mumbai-BCDR-Backup-Vault-Created.png](screenshots/35-Mumbai-BCDR-Backup-Vault-Created.png)
-   [36-Singapore-BCDR-DR-Backup-Vault-Created.png](screenshots/36-Singapore-BCDR-DR-Backup-Vault-Created.png)
-   [37-Mumbai-BCDR-Backup-Plan-Resource-Assignment.png](screenshots/37-Mumbai-BCDR-Backup-Plan-Resource-Assignment.png)

### Singapore networking and EC2

-   [38-BCDR-Singapore-VPC-Created.png](screenshots/38-BCDR-Singapore-VPC-Created.png)
-   [39-BCDR-Singapore-Subnets-Created.png](screenshots/39-BCDR-Singapore-Subnets-Created.png)
-   [40-BCDR-Singapore-IGW-Created.png](screenshots/40-BCDR-Singapore-IGW-Created.png)
-   [41-BCDR-Singapore-Public-Route-Table.png](screenshots/41-BCDR-Singapore-Public-Route-Table.png)
-   [42-BCDR-Singapore-Public-Subnet-Associations.png](screenshots/42-BCDR-Singapore-Public-Subnet-Associations.png)
-   [43-BCDR-Singapore-Private-Route-Table.png](screenshots/43-BCDR-Singapore-Private-Route-Table.png)
-   [44-BCDR-Singapore-Private-Subnet-Associations.png](screenshots/44-BCDR-Singapore-Private-Subnet-Associations.png)
-   [45-BCDR-Singapore-Public-Subnet-IP-Settings.png](screenshots/45-BCDR-Singapore-Public-Subnet-IP-Settings.png)
-   [46-BCDR-Singapore-Security-Group-Created.png](screenshots/46-BCDR-Singapore-Security-Group-Created.png)
-   [47-BCDR-Singapore-KeyPair-Created.png](screenshots/47-BCDR-Singapore-KeyPair-Created.png)
-   [48-BCDR-Singapore-NAT-Gateway-Created.png](screenshots/48-BCDR-Singapore-NAT-Gateway-Created.png)
-   [49-BCDR-Singapore-Private-Route-Table-Updated.png](screenshots/49-BCDR-Singapore-Private-Route-Table-Updated.png)
-   [50-BCDR-Singapore-EC2-Launched.png](screenshots/50-BCDR-Singapore-EC2-Launched.png)
-   [51-BCDR-Singapore-EC2-SSH-Connection.png](screenshots/51-BCDR-Singapore-EC2-SSH-Connection.png)
-   [52-BCDR-Singapore-Apache-Web-Application.png](screenshots/52-BCDR-Singapore-Apache-Web-Application.png)
-   [53-BCDR-Singapore-EC2-02-Launched.png](screenshots/53-BCDR-Singapore-EC2-02-Launched.png)

### Singapore storage and recovery

-   [54-Singapore-BCDR-DR-EFS-Created.png](screenshots/54-Singapore-BCDR-DR-EFS-Created.png)
-   [55-Singapore-BCDR-EFS-NFS-Security-Group-Rule.png](screenshots/55-Singapore-BCDR-EFS-NFS-Security-Group-Rule.png)
-   [56-Singapore-BCDR-EFS-Mounted-Primary-EC2.png](screenshots/56-Singapore-BCDR-EFS-Mounted-Primary-EC2.png)
-   [57-Singapore-BCDR-EFS-Shared-Storage-Verified.png](screenshots/57-Singapore-BCDR-EFS-Shared-Storage-Verified.png)
-   [58-Singapore-BCDR-EBS-Volume-Restored.png](screenshots/58-Singapore-BCDR-EBS-Volume-Restored.png)
-   [59-Singapore-BCDR-EBS-Volume-Attached.png](screenshots/59-Singapore-BCDR-EBS-Volume-Attached.png)
-   [60-Singapore-BCDR-EBS-Recovery-Verified.png](screenshots/60-Singapore-BCDR-EBS-Recovery-Verified.png)
-   [61-Singapore-BCDR-RDS-Snapshot-Copied.png](screenshots/61-Singapore-BCDR-RDS-Snapshot-Copied.png)
-   [62-Singapore-BCDR-RDS-Restored.png](screenshots/62-Singapore-BCDR-RDS-Restored.png)
-   [63-Singapore-BCDR-RDS-MySQL-Security-Group-Rule.png](screenshots/63-Singapore-BCDR-RDS-MySQL-Security-Group-Rule.png)
-   [64-Singapore-BCDR-RDS-Records-Verified.png](screenshots/64-Singapore-BCDR-RDS-Records-Verified.png)
-   [65-Singapore-BCDR-Cross-Region-Recovery-Points.png](screenshots/65-Singapore-BCDR-Cross-Region-Recovery-Points.png)

### Monitoring and notifications

-   [66-BCDR-Mumbai-SNS-Topic-Created.png](screenshots/66-BCDR-Mumbai-SNS-Topic-Created.png)
-   [67-BCDR-Mumbai-SNS-Email-Subscription-Confirmed.png](screenshots/67-BCDR-Mumbai-SNS-Email-Subscription-Confirmed.png)

## 14. Author

**Sohan Dinakar**\
AWS Cloud & DevOps Learner

GitHub: [sohandinakar](https://github.com/sohandinakar)

------------------------------------------------------------------------

**Note:** Account IDs and sensitive information in screenshots should be
masked before publishing. Private AWS key files are excluded from this
repository.
