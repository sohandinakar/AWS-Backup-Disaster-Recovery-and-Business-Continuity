# Disaster Recovery Procedure



## 1. Project Overview



This document explains how to recover AWS resources when the primary Mumbai Region becomes unavailable.



## 2. AWS Regions



\- Primary Region: Mumbai (`ap-south-1`)

\- Disaster Recovery Region: Singapore (`ap-southeast-1`)



## 3. Disaster Recovery Resources



The Singapore Region contains the following recovery resources:



\- EC2 Instances

\- Restored EBS Volume

\- Amazon EFS

\- Restored RDS MySQL Database

\- S3 Bucket

\- AWS Backup DR Vault



## 4. Recovery Steps



1\. Check the status of the primary AWS resources in Mumbai.

2\. Open the Singapore DR Backup Vault.

3\. Check the available recovery points.

4\. Select the required recovery point.

5\. Restore the required AWS resource in Singapore.

6\. Verify the restored resource.

7\. Check whether the recovered resources are working correctly.



## 5. Recovery Validation



The project includes recovery activities for:



\- EC2 instance recovery

\- EBS volume restoration

\- EFS data recovery

\- RDS database restoration



## 6. Conclusion



This project demonstrates how AWS Backup and disaster recovery resources can help recover important business data and services in a separate AWS Region.

