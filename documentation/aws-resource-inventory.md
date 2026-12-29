\# AWS Resource Inventory



\## 1. Project Regions



\- Primary Region: Mumbai (ap-south-1)

\- DR Region: Singapore (ap-southeast-1)



\## 2. Mumbai - Primary Region



| AWS Service | Resource Name |

|---|---|

| VPC | BCDR-Mumbai-VPC |

| EC2 | BCDR-Mumbai-EC2 |

| EC2 | BCDR-Mumbai-EC2-02 |

| EBS | Mumbai-BCDR-Data-Volume |

| EFS | Mumbai-BCDR-Shared-EFS |

| S3 | sohan-bcdr-mumbai-2026 |

| RDS | BCDR-Mumbai-MySQL |

| AWS Backup Vault | Mumbai-BCDR-Backup-Vault |

| AWS Backup Plan | Mumbai-BCDR-Backup-Plan |

| DLM | Mumbai-BCDR-EBS-Daily-Backup-Policy |

| SNS | BCDR-Mumbai-Alerts |



\## 3. Singapore - DR Region



| AWS Service | Resource Name |

|---|---|

| VPC | BCDR-Singapore-VPC |

| EC2 | BCDR-Singapore-EC2 |

| EC2 | BCDR-Singapore-EC2-02 |

| EBS | Singapore-BCDR-Restored-Data-Volume |

| EFS | Singapore-BCDR-DR-EFS |

| S3 | sohan-bcdr-singapore-2026 |

| RDS | BCDR-Singapore-Restore-MySQL |

| AWS Backup Vault | Singapore-BCDR-DR-Vault |



\## 4. Network Configuration



| Region | VPC CIDR |

|---|---|

| Mumbai | 10.0.0.0/16 |

| Singapore | 10.1.0.0/16 |



\## 5. Note



This inventory lists the main AWS resources used in the project. Resource availability and status may change after cleanup.

