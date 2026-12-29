\# Disaster Recovery Procedure



\## 1. Overview



This document explains the disaster recovery process for the AWS project.



\## 2. AWS Regions



\- Primary Region: Mumbai (ap-south-1)

\- DR Region: Singapore (ap-southeast-1)



\## 3. Disaster Recovery Resources



The Singapore DR environment includes:



\- EC2 Instances

\- Restored EBS Volume

\- DR EFS

\- Restored RDS MySQL

\- S3 Bucket

\- AWS Backup DR Vault



\## 4. Recovery Procedure



1\. Check the availability of the Mumbai primary resources.

2\. Verify recovery points in the Singapore DR Backup Vault.

3\. Select the required recovery point.

4\. Restore the required AWS resource in Singapore.

5\. Verify the restored resource.

6\. Check application and data availability.



\## 5. Recovery Validation



The project includes recovery validation for:



\- EC2 instances

\- EBS volumes

\- EFS file system

\- RDS MySQL database



\## 6. Result



The disaster recovery environment in Singapore provides a separate recovery location for the primary Mumbai environment.

