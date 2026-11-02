# Linux Server on AWS EC2

Hands-on project: launching and managing a Linux server on AWS, with automated backups to S3 and DNS via Route 53.

**Tech stack:** AWS EC2, S3, Route 53, Linux, Bash

## What I did
- Launched and configured a Linux EC2 instance
- Created users and managed file permissions
- Wrote a Bash script, scheduled with cron, to back up a folder to an S3 bucket
- Set up a Route 53 DNS record pointing to the server
- Monitored disk and CPU usage

## Scripts
| Script | Purpose |
|---|---|
| `scripts/backup_to_s3.sh` | Archives a folder and uploads it to S3 |
| `scripts/monitor.sh` | Prints CPU and disk usage |

## Setup notes
```bash
# Create a user and set permissions
sudo adduser devuser
sudo chown -R devuser:devuser /home/devuser/data
sudo chmod 750 /home/devuser/data

# Schedule the backup every day at 2 AM
crontab -e
0 2 * * * /home/ec2-user/scripts/backup_to_s3.sh >> /var/log/backup.log 2>&1
```
The instance needs an IAM role with permission to write to the S3 bucket (no access keys stored on the server).

## Route 53
Create an `A` record in the hosted zone that points the domain name to the instance's Elastic IP.
