# Architecture

An EC2 Linux instance with an IAM role, an Elastic IP and a Route 53 `A` record. A cron job runs `scripts/backup_to_s3.sh` daily at 2 AM to archive a folder and upload it to S3; `scripts/monitor.sh` reports CPU and disk usage.

```mermaid
flowchart TD
    U([User]) --> R53[Route 53 A record]
    R53 --> EIP[Elastic IP]
    EIP --> EC2[EC2 Linux instance]
    EC2 --> CRON[cron 02:00]
    CRON --> BK[backup_to_s3.sh]
    BK --> S3[(S3 bucket)]
    ROLE[IAM role] -.write access.-> S3
    EC2 -.assumes.-> ROLE
```

## Notes

- No access keys are stored on the instance; the role provides credentials.
- This is a single-instance lab with no redundancy.
