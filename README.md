\# AWS Backup, Disaster Recovery \& Business Continuity



\### Multi-Region Architecture | Mumbai (Primary) → Singapore (Disaster Recovery)



\\<div align="center">







\\





\*\*A hands-on project demonstrating data protection, backup automation, cross-Region recovery and application restoration on AWS.\*\*



\\</div>



\---



\## AWS Multi-Region Backup Architecture



\\<div align="center">



\\<img src="architecture/AWS-Multi-Region-Backup-Architecture.png" alt="AWS Multi-Region Backup Architecture" width="100%">



\*\*Figure: AWS Backup, Disaster Recovery and Business Continuity Architecture\*\*



\\</div>



\---



\\<div align="center">



\\<table> \\<tr> \\<th>Primary Environment\\</th> \\<th>Disaster Recovery Environment\\</th> \\</tr> \\<tr> \\<td align="center">



\*\*Mumbai, India\*\*



`ap-south-1`



Primary application and AWS resources



\\</td> \\<td align="center">



\*\*Singapore\*\*



`ap-southeast-1`



Recovery infrastructure and replicated data



\\</td> \\</tr> \\</table>



\\</div>



\## 1. Project Overview



This project implements a multi-Region backup and disaster recovery solution using AWS services. The Mumbai Region hosts the primary application and business resources, while the Singapore Region provides a recovery environment for restoring application infrastructure and data.



The project demonstrates protection and recovery across the following layers:



\\<table> \\<tr> \\<th>Layer\\</th> \\<th>AWS Service\\</th> \\<th>What This Project Demonstrates\\</th> \\</tr> \\<tr> \\<td>Compute\\</td> \\<td>Amazon EC2, AMI\\</td> \\<td>Application hosting, AMI creation and cross-Region recovery\\</td> \\</tr> \\<tr> \\<td>Block Storage\\</td> \\<td>Amazon EBS\\</td> \\<td>Encrypted data volumes, snapshots and volume restoration\\</td> \\</tr> \\<tr> \\<td>Shared File Storage\\</td> \\<td>Amazon EFS\\</td> \\<td>Shared file access across EC2 instances\\</td> \\</tr> \\<tr> \\<td>Object Storage\\</td> \\<td>Amazon S3\\</td> \\<td>Business data, versioning, replication and lifecycle management\\</td> \\</tr> \\<tr> \\<td>Relational Database\\</td> \\<td>Amazon RDS for MySQL\\</td> \\<td>Database snapshots, cross-Region snapshot copy and restore\\</td> \\</tr> \\<tr> \\<td>Backup\\</td> \\<td>AWS Backup, Data Lifecycle Manager\\</td> \\<td>Backup plans, backup vaults, retention and snapshot automation\\</td> \\</tr> \\<tr> \\<td>Networking\\</td> \\<td>Amazon VPC\\</td> \\<td>Multi-Region VPCs, subnets, route tables and security groups\\</td> \\</tr> \\<tr> \\<td>Notifications\\</td> \\<td>Amazon SNS\\</td> \\<td>AWS Backup event notifications\\</td> \\</tr> \\</table>



\## 2. Detailed Architecture (Mermaid)



The architecture below shows the primary environment in Mumbai and the disaster recovery environment in Singapore. It also shows the main data-protection and recovery paths used in the project.



```mermaid

flowchart TB

&#x20;   subgraph M\["MUMBAI REGION - PRIMARY | ap-south-1"]

&#x20;       direction TB

&#x20;       MVPC\["Mumbai VPC<br/>10.0.0.0/16"]

&#x20;       MNET\["Public and Private Subnets<br/>Across Availability Zones"]

&#x20;       MEC2\["EC2 Application Servers<br/>Apache Web Application"]

&#x20;       MEBS\[("Encrypted EBS<br/>10 GiB Data Volume")]

&#x20;       MEFS\[("Mumbai Shared EFS")]

&#x20;       MS3\[("Mumbai S3 Bucket<br/>sohan-bcdr-mumbai-2026")]

&#x20;       MRDS\[("RDS MySQL<br/>BCDR-Mumbai-MySQL")]

&#x20;       MDLM\["Data Lifecycle Manager<br/>Daily EBS Snapshots"]

&#x20;       MBACK\["AWS Backup<br/>Mumbai Backup Vault"]

&#x20;       MSNS\["Amazon SNS<br/>BCDR-Mumbai-Alerts"]



&#x20;       MVPC --> MNET

&#x20;       MNET --> MEC2

&#x20;       MEC2 --> MEBS

&#x20;       MEC2 --> MEFS

&#x20;       MEC2 --> MS3

&#x20;       MEC2 --> MRDS

&#x20;       MEBS --> MDLM

&#x20;       MEC2 --> MBACK

&#x20;       MEBS --> MBACK

&#x20;       MEFS --> MBACK

&#x20;       MRDS --> MBACK

&#x20;       MBACK --> MSNS

&#x20;   end



&#x20;   subgraph S\["SINGAPORE REGION - DISASTER RECOVERY | ap-southeast-1"]

&#x20;       direction TB

&#x20;       SVPC\["Singapore VPC<br/>10.1.0.0/16"]

&#x20;       SNET\["Public and Private Subnets"]

&#x20;       SEC2\["Recovered EC2 Instances<br/>Apache Web Application"]

&#x20;       SEBS\[("Restored EBS Volume")]

&#x20;       SEFS\[("Singapore DR EFS")]

&#x20;       SS3\[("Singapore S3 Replica Bucket<br/>sohan-bcdr-singapore-2026")]

&#x20;       SRDS\[("Restored RDS MySQL")]

&#x20;       SBACK\["Singapore DR Backup Vault"]



&#x20;       SVPC --> SNET

&#x20;       SNET --> SEC2

&#x20;       SEC2 --> SEBS

&#x20;       SEC2 --> SEFS

&#x20;       SEC2 --> SRDS

&#x20;   end



&#x20;   MS3 -->|"S3 Cross-Region Replication"| SS3

&#x20;   MEC2 -->|"AMI Copy and EC2 Recovery"| SEC2

&#x20;   MDLM -->|"Snapshot Copy and Volume Restore"| SEBS

&#x20;   MRDS -->|"RDS Snapshot Copy and Restore"| SRDS

&#x20;   MBACK -->|"AWS Backup Cross-Region Copy"| SBACK



&#x20;   classDef primary fill:#fff3e0,stroke:#e58a22,color:#242424,stroke-width:1.5px

&#x20;   classDef recovery fill:#e8f5e9,stroke:#39965a,color:#242424,stroke-width:1.5px

&#x20;   class MVPC,MNET,MEC2,MEBS,MEFS,MS3,MRDS,MDLM,MBACK,MSNS primary

&#x20;   class SVPC,SNET,SEC2,SEBS,SEFS,SS3,SRDS,SBACK recovery

```



\## 3. AWS Services and Technologies



\\<table>

\\<tr>

\\<th>Category\\</th>

\\<th>Services / Technologies\\</th>

\\<th>Purpose\\</th>

\\</tr>

\\<tr>

\\<td>Compute\\</td>

\\<td>Amazon EC2, AMI\\</td>

\\<td>Host the Apache application and provide a recovery image\\</td>

\\</tr>

\\<tr>

\\<td>Storage\\</td>

\\<td>Amazon EBS, EFS, S3\\</td>

\\<td>Block, shared file and object storage\\</td>

\\</tr>

\\<tr>

\\<td>Database\\</td>

\\<td>Amazon RDS for MySQL\\</td>

\\<td>Store and recover relational business records\\</td>

\\</tr>

\\<tr>

\\<td>Backup\\</td>

\\<td>AWS Backup, Data Lifecycle Manager\\</td>

\\<td>Schedule backups, manage retention and copy recovery points\\</td>

\\</tr>

\\<tr>

\\<td>Networking\\</td>

\\<td>Amazon VPC, subnets, route tables, Internet Gateway, NAT Gateway\\</td>

\\<td>Build isolated network environments in both Regions\\</td>

\\</tr>

\\<tr>

\\<td>Security\\</td>

\\<td>IAM, security groups, encryption\\</td>

\\<td>Control access and protect stored data\\</td>

\\</tr>

\\<tr>

\\<td>Monitoring\\</td>

\\<td>Amazon CloudWatch\\</td>

\\<td>Inspect AWS Backup metrics\\</td>

\\</tr>

\\<tr>

\\<td>Notifications\\</td>

\\<td>Amazon SNS\\</td>

\\<td>Receive backup, copy and restore event notifications\\</td>

\\</tr>

\\<tr>

\\<td>Operating System / Web Server\\</td>

\\<td>Linux, Apache HTTP Server\\</td>

\\<td>Run the application on EC2\\</td>

\\</tr>

\\</table>



\## 4. AWS Resource Inventory



\\<table>

\\<tr>

\\<th>Resource\\</th>

\\<th>Mumbai — Primary\\</th>

\\<th>Singapore — DR\\</th>

\\</tr>

\\<tr>\\<td>Region\\</td>\\<td>\\<code>ap-south-1\\</code>\\</td>\\<td>\\<code>ap-southeast-1\\</code>\\</td>\\</tr>

\\<tr>\\<td>VPC\\</td>\\<td>\\<code>BCDR-Mumbai-VPC\\</code> — \\<code>10.0.0.0/16\\</code>\\</td>\\<td>\\<code>BCDR-Singapore-VPC\\</code> — \\<code>10.1.0.0/16\\</code>\\</td>\\</tr>

\\<tr>\\<td>Public Subnets\\</td>\\<td>\\<code>10.0.1.0/24\\</code>, \\<code>10.0.2.0/24\\</code>\\</td>\\<td>\\<code>10.1.1.0/24\\</code>, \\<code>10.1.2.0/24\\</code>\\</td>\\</tr>

\\<tr>\\<td>Private Subnets\\</td>\\<td>\\<code>10.0.11.0/24\\</code>, \\<code>10.0.12.0/24\\</code>\\</td>\\<td>\\<code>10.1.11.0/24\\</code>, \\<code>10.1.12.0/24\\</code>\\</td>\\</tr>

\\<tr>\\<td>EC2\\</td>\\<td>\\<code>BCDR-Mumbai-EC2\\</code>, \\<code>BCDR-Mumbai-EC2-02\\</code>\\</td>\\<td>\\<code>BCDR-Singapore-EC2\\</code>, \\<code>BCDR-Singapore-EC2-02\\</code>\\</td>\\</tr>

\\<tr>\\<td>Web Server\\</td>\\<td>Apache HTTP Server\\</td>\\<td>Apache HTTP Server\\</td>\\</tr>

\\<tr>\\<td>EBS\\</td>\\<td>\\<code>Mumbai-BCDR-Data-Volume\\</code>\\</td>\\<td>\\<code>Singapore-BCDR-Restored-Data-Volume\\</code>\\</td>\\</tr>

\\<tr>\\<td>EFS\\</td>\\<td>\\<code>Mumbai-BCDR-Shared-EFS\\</code>\\</td>\\<td>\\<code>Singapore-BCDR-DR-EFS\\</code>\\</td>\\</tr>

\\<tr>\\<td>S3\\</td>\\<td>\\<code>sohan-bcdr-mumbai-2026\\</code>\\</td>\\<td>\\<code>sohan-bcdr-singapore-2026\\</code>\\</td>\\</tr>

\\<tr>\\<td>RDS\\</td>\\<td>\\<code>BCDR-Mumbai-MySQL\\</code>\\</td>\\<td>\\<code>BCDR-Singapore-Restore-MySQL\\</code>\\</td>\\</tr>

\\<tr>\\<td>AWS Backup Vault\\</td>\\<td>\\<code>Mumbai-BCDR-Backup-Vault\\</code>\\</td>\\<td>\\<code>Singapore-BCDR-DR-Vault\\</code>\\</td>\\</tr>

\\<tr>\\<td>Backup Plan\\</td>\\<td>\\<code>Mumbai-BCDR-Backup-Plan\\</code>\\</td>\\<td>Cross-Region recovery copies\\</td>\\</tr>

\\<tr>\\<td>DLM Policy\\</td>\\<td>\\<code>Mumbai-BCDR-EBS-Daily-Backup-Policy\\</code>\\</td>\\<td>Copied snapshot recovery\\</td>\\</tr>

\\<tr>\\<td>SNS Topic\\</td>\\<td>\\<code>BCDR-Mumbai-Alerts\\</code>\\</td>\\<td>Not configured\\</td>\\</tr>

\\</table>



\## 5. Project Requirements and Completion



\\<table>

\\<tr>\\<th>No.\\</th>\\<th>Requirement\\</th>\\<th>Status\\</th>\\</tr>

\\<tr>\\<td>1\\</td>\\<td>Deploy an application on EC2\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>2\\</td>\\<td>Attach EBS volumes to EC2\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>3\\</td>\\<td>Create EFS and mount it on multiple EC2 instances\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>4\\</td>\\<td>Store business files in S3\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>5\\</td>\\<td>Deploy an RDS MySQL database\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>6\\</td>\\<td>Configure automated EBS snapshots\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>7\\</td>\\<td>Create EC2 AMIs\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>8\\</td>\\<td>Configure AWS Backup plans and vaults\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>9\\</td>\\<td>Configure backup retention\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>10\\</td>\\<td>Enable S3 versioning and lifecycle management\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>11\\</td>\\<td>Configure cross-Region backup copies\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>12\\</td>\\<td>Recover application infrastructure in Singapore\\</td>\\<td>Recovery verified\\</td>\\</tr>

\\<tr>\\<td>13\\</td>\\<td>Restore RDS from a snapshot\\</td>\\<td>Completed\\</td>\\</tr>

\\<tr>\\<td>14\\</td>\\<td>Monitor backup and recovery using CloudWatch and SNS\\</td>\\<td>Partially implemented — AWS Backup metrics were inspected, but no CloudWatch alarm was created; SNS notifications were configured\\</td>\\</tr>

\\</table>



\## 6. Implementation Details



\### 6.1 Multi-Region Networking



\- Created separate VPCs in Mumbai and Singapore.

\- Configured public and private subnets across Availability Zones.

\- Created Internet Gateways and public/private route tables.

\- Configured NAT Gateways for private-subnet outbound connectivity.

\- Configured security groups to control access to the application and supporting services.



\### 6.2 EC2 Application Deployment and Recovery



\- Launched two EC2 instances in Mumbai.

\- Installed and configured Apache HTTP Server.

\- Hosted the project web application.

\- Created an AMI from the primary web server.

\- Copied the AMI to Singapore.

\- Launched the recovery application in Singapore from the copied AMI.

\- Verified that the Apache application was accessible in the DR Region.



\### 6.3 EBS Backup and Recovery



\- Created an encrypted 10 GiB gp3 EBS data volume.

\- Attached and mounted the volume on the Mumbai EC2 instance.

\- Created a manual EBS snapshot.

\- Configured a daily automated snapshot policy using Data Lifecycle Manager.

\- Copied the snapshot to Singapore.

\- Created and attached a restored EBS volume in Singapore.

\- Mounted the restored XFS file system and verified the recovered data.



\### 6.4 EFS Shared Storage



\- Created encrypted EFS file systems in Mumbai and Singapore.

\- Configured mount targets in the required subnets.

\- Configured NFS security group access.

\- Mounted EFS on multiple EC2 instances.

\- Verified shared file access from the instances.



\### 6.5 S3 Versioning, Replication and Lifecycle



\- Created the Mumbai and Singapore S3 buckets.

\- Enabled S3 versioning.

\- Uploaded business data to the primary bucket.

\- Configured Cross-Region Replication from Mumbai to Singapore.

\- Verified replicated objects in the Singapore bucket.

\- Configured lifecycle transitions to S3 Standard-IA after 30 days.



\### 6.6 RDS MySQL Backup and Recovery



\- Deployed `BCDR-Mumbai-MySQL` in private subnets.

\- Created a `business\_records` table.

\- Inserted and verified sample business records.

\- Created a manual RDS snapshot.

\- Copied the snapshot to Singapore.

\- Restored the database as `BCDR-Singapore-Restore-MySQL`.

\- Connected from the Singapore EC2 instance.

\- Verified the restored database records.



\### 6.7 AWS Backup Configuration



\\<table>

\\<tr>\\<th>Setting\\</th>\\<th>Configuration\\</th>\\</tr>

\\<tr>\\<td>Mumbai Backup Vault\\</td>\\<td>\\<code>Mumbai-BCDR-Backup-Vault\\</code>\\</td>\\</tr>

\\<tr>\\<td>Singapore Backup Vault\\</td>\\<td>\\<code>Singapore-BCDR-DR-Vault\\</code>\\</td>\\</tr>

\\<tr>\\<td>Backup Plan\\</td>\\<td>\\<code>Mumbai-BCDR-Backup-Plan\\</code>\\</td>\\</tr>

\\<tr>\\<td>Backup Rule\\</td>\\<td>\\<code>Daily-BCDR-Backup-Rule\\</code>\\</td>\\</tr>

\\<tr>\\<td>Backup Frequency\\</td>\\<td>Daily\\</td>\\</tr>

\\<tr>\\<td>Recovery Point Retention\\</td>\\<td>7 days\\</td>\\</tr>

\\<tr>\\<td>Protected Resources\\</td>\\<td>EC2, EBS, EFS and RDS\\</td>\\</tr>

\\<tr>\\<td>Cross-Region Copy Destination\\</td>\\<td>Singapore DR vault\\</td>\\</tr>

\\</table>



The lab verification recorded five completed recovery points in the Mumbai backup vault and five completed cross-Region recovery points in the Singapore DR vault.



\## 7. Disaster Recovery Validation



\\<table>

\\<tr>\\<th>Component\\</th>\\<th>Recovery Activity\\</th>\\<th>Result\\</th>\\</tr>

\\<tr>\\<td>EC2\\</td>\\<td>Launched a Singapore EC2 instance from the copied AMI\\</td>\\<td>Verified\\</td>\\</tr>

\\<tr>\\<td>Apache\\</td>\\<td>Checked the application in the Singapore Region\\</td>\\<td>Verified\\</td>\\</tr>

\\<tr>\\<td>EBS\\</td>\\<td>Restored and mounted the copied EBS snapshot\\</td>\\<td>Verified\\</td>\\</tr>

\\<tr>\\<td>EFS\\</td>\\<td>Checked shared storage access from multiple EC2 instances\\</td>\\<td>Verified\\</td>\\</tr>

\\<tr>\\<td>S3\\</td>\\<td>Checked replicated objects in the Singapore bucket\\</td>\\<td>Verified\\</td>\\</tr>

\\<tr>\\<td>RDS\\</td>\\<td>Restored the MySQL snapshot and queried business records\\</td>\\<td>Verified\\</td>\\</tr>

\\<tr>\\<td>AWS Backup\\</td>\\<td>Checked cross-Region recovery points\\</td>\\<td>Verified\\</td>\\</tr>

\\</table>



\## 8. Monitoring and Notifications



\### AWS Backup



The AWS Backup dashboard was reviewed during project validation.



\\<table>

\\<tr>\\<th>Job Metric\\</th>\\<th>Observed Result\\</th>\\</tr>

\\<tr>\\<td>Completed Jobs\\</td>\\<td>6\\</td>\\</tr>

\\<tr>\\<td>Failed Jobs\\</td>\\<td>0\\</td>\\</tr>

\\<tr>\\<td>Expired Jobs\\</td>\\<td>0\\</td>\\</tr>

\\<tr>\\<td>Completed Jobs with Issues\\</td>\\<td>0\\</td>\\</tr>

\\</table>



Completed recovery points were also verified in both backup vaults.



\### Amazon CloudWatch



The following AWS Backup metrics were inspected:



\- `NumberOfBackupJobsRunning`

\- `NumberOfBackupJobsCompleted`

\- `NumberOfRecoveryPointsCompleted`



No datapoints were available for these metrics during testing. Therefore, a CloudWatch alarm was not created.



\### Amazon SNS



The SNS topic `BCDR-Mumbai-Alerts` was created in `ap-south-1`.



\- Email subscription was confirmed.

\- AWS Backup publishing permissions were configured.

\- The topic was associated with `Mumbai-BCDR-Backup-Vault`.

\- Backup, copy and restore notification event types were configured.



Detailed notes are available in \[Monitoring and Alerting](documentation/monitoring-and-alerting.md).



\## 9. Security



Security measures implemented in the lab include:



\- Encrypted EBS volumes.

\- Encrypted EFS file systems.

\- Encrypted RDS database storage.

\- Amazon S3 Block Public Access.

\- S3 server-side encryption.

\- IAM roles for AWS Backup and S3 replication.

\- Security groups controlling SSH, HTTP, HTTPS, MySQL and NFS access.

\- Private AWS key files excluded from Git tracking.



\*\*Repository safety:\*\* AWS private key files (`.pem` and `.ppk`) and local AWS credential files are excluded through `.gitignore`. Account IDs and sensitive information in screenshots are masked.



\## 10. Recovery Objectives



The following values are design targets for this lab, not measured recovery guarantees or AWS service-level commitments.



\\<table>

\\<tr>\\<th>Component\\</th>\\<th>Protection Method\\</th>\\<th>Target RPO\\</th>\\<th>Target RTO\\</th>\\</tr>

\\<tr>\\<td>EC2\\</td>\\<td>AMI copied to Singapore\\</td>\\<td>Time of latest AMI\\</td>\\<td>10–15 minutes\\</td>\\</tr>

\\<tr>\\<td>EBS\\</td>\\<td>Daily snapshots and AWS Backup\\</td>\\<td>Up to 24 hours\\</td>\\<td>Approximately 10 minutes\\</td>\\</tr>

\\<tr>\\<td>EFS\\</td>\\<td>AWS Backup protection\\</td>\\<td>Depends on backup frequency\\</td>\\<td>Approximately 15–30 minutes\\</td>\\</tr>

\\<tr>\\<td>S3\\</td>\\<td>Versioning and Cross-Region Replication\\</td>\\<td>Depends on replication lag\\</td>\\<td>Access through replica bucket\\</td>\\</tr>

\\<tr>\\<td>RDS\\</td>\\<td>Snapshot copy and restore\\</td>\\<td>Time of latest snapshot\\</td>\\<td>Approximately 15–30 minutes\\</td>\\</tr>

\\</table>



Actual RPO and RTO depend on backup frequency, resource size, service availability and the recovery steps required. These targets were not measured through formal recovery-time testing.



\## 11. Cost Control and Cleanup



AWS resources can continue to incur charges even when they are not actively used. Review the resources created in both Regions before leaving the lab environment.



Check resources such as:



\- EC2 instances and related AMIs.

\- RDS databases and snapshots.

\- NAT Gateways.

\- EFS file systems and mount targets.

\- EBS volumes and snapshots.

\- AWS Backup recovery points and backup vaults.

\- S3 buckets, object versions and replication configuration.



Keep any required project evidence before deleting resources. Follow the cleanup process carefully so that required backups or project evidence are not removed unintentionally.



\## 12. Repository Structure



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

│   ├── 01-BCDR-Mumbai-VPC-Created.png

│   ├── ...

│   └── 67-BCDR-Mumbai-SNS-Email-Subscription-Confirmed.png

│

├── .gitignore

├── business-data.txt

├── replication-test.txt

└── README.md

```



The `screenshots/` directory contains the numbered, masked implementation and verification evidence. The architecture diagram is maintained as a PNG image and the detailed architecture is also available in Mermaid format in this README. Private key files are kept locally and excluded from Git.



\## Author



\*\*Sohan Dinakar\*\* - AWS Cloud \& DevOps Engineer | Pune, India



\[LinkedIn](https://www.linkedin.com/in/sohan-dinakar-15b1662a9/) | \[GitHub](https://github.com/sohandinakar)



\*Account IDs in screenshots are masked.\*



