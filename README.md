# Linux Server on AWS EC2 — Hands-On Administration Lab

![AWS EC2](https://img.shields.io/badge/AWS%20EC2-FF9900?logo=amazonec2&logoColor=white) ![S3](https://img.shields.io/badge/S3-569A31?logo=amazons3&logoColor=white) ![Route 53](https://img.shields.io/badge/Route%2053-8C4FFF?logo=amazonroute53&logoColor=white) ![Bash](https://img.shields.io/badge/Bash-4EAA25?logo=gnubash&logoColor=white)

A hands-on project: launching and managing a Linux server on AWS, with automated backups to S3 and DNS through Route 53.

> **Stack:** AWS EC2 · S3 · Route 53 · IAM · Linux · Bash · cron

---

## Contents

- [Why I built this](#why-i-built-this)
- [Screenshots](#screenshots)
- [Features](#features)
- [How it works](#how-it-works)
- [Quick start](#quick-start)
- [Scripts](#scripts)
- [Project structure](#project-structure)
- [Architecture](#architecture)
- [Testing](#testing)
- [Security](#security)
- [Deployment](#deployment)
- [Configuration](#configuration)
- [Extending the project](#extending-the-project)
- [Future improvements](#future-improvements)
- [Further documentation](#further-documentation)

---

## Why I built this

This lab practises the day-to-day tasks of looking after a Linux server in the cloud:

- **Provisioning:** launching and configuring an EC2 instance.
- **Access control:** users and file permissions.
- **Automation:** a scheduled Bash backup to S3.
- **Networking:** a DNS record for the server.
- **Operations:** watching disk and CPU usage.

## Screenshots

No screenshots have been added. The lab is made of shell scripts and AWS console steps, so the useful artefacts are the scripts below.

## Features

| Area | What it covers |
| --- | --- |
| **Compute** | Launching and configuring a Linux EC2 instance |
| **Users and permissions** | Creating users and managing file ownership and modes |
| **Backups** | A Bash script, scheduled with cron, that archives a folder and uploads it to an S3 bucket |
| **DNS** | A Route 53 `A` record pointing a domain name to the instance |
| **Monitoring** | CPU and disk usage reporting |

## How it works

```mermaid
flowchart LR
    CRON[cron: daily 2 AM] --> B[backup_to_s3.sh]
    B --> AR[Archive folder]
    AR --> S3[(S3 bucket)]
    IAM[IAM role on the instance] -.permission.-> S3
    DNS[Route 53 A record] --> EIP[Elastic IP]
    EIP --> EC2[EC2 instance]
    M[monitor.sh] --> EC2
```

The instance uses an IAM role with permission to write to the S3 bucket, so **no access keys are stored on the server**.

## Quick start

On the instance:

```bash
# Create a user and set permissions
sudo adduser devuser
sudo chown -R devuser:devuser /home/devuser/data
sudo chmod 750 /home/devuser/data

# Schedule the backup every day at 2 AM
crontab -e
0 2 * * * /home/ec2-user/scripts/backup_to_s3.sh >> /var/log/backup.log 2>&1
```

For DNS, create an `A` record in the hosted zone that points the domain name to the instance's Elastic IP.

## Scripts

| Script | Purpose |
| --- | --- |
| `scripts/backup_to_s3.sh` | Archives a folder and uploads it to S3 |
| `scripts/monitor.sh` | Prints CPU and disk usage |

## Project structure

```
linux-server-aws-ec2/
├── scripts/
│   ├── backup_to_s3.sh    # Archive a folder and upload it to S3
│   └── monitor.sh         # CPU and disk usage
├── docs/ARCHITECTURE.md
└── README.md
```

## Architecture

- One EC2 instance with an IAM role, an Elastic IP and a Route 53 record.
- Backups go from the instance to S3 over the AWS API, authorised by the instance role.
- More detail in [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md).

## Testing

There are no automated tests. The scripts were checked by running them on the instance. They can also be linted locally with `shellcheck scripts/*.sh`.

## Security

- The instance reaches S3 through an **IAM role**, not stored access keys.
- Data directories are restricted with `chmod 750` and owned by a dedicated user.
- Keep the security group limited to the ports you need (for example SSH from your own IP).

## Deployment

This is a manual lab, not an automated deployment. The steps are the setup notes above plus the AWS console actions (launch the instance, attach the IAM role, allocate the Elastic IP, create the Route 53 record).

## Configuration

The backup script's source folder and bucket name are set inside `scripts/backup_to_s3.sh`; edit them for your environment.

## Extending the project

- Add retention (delete backups older than N days) to the backup script.
- Send the monitoring output to CloudWatch or an alert.
- Describe the infrastructure as Terraform or CloudFormation.

## Future improvements

What I'd build next, roughly in priority order:

1. Infrastructure as code for the instance, role and DNS record.
2. Backup retention and a restore test.
3. Alerting when disk or CPU crosses a threshold.

## Further documentation

- [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md)
- [`CONTRIBUTING.md`](CONTRIBUTING.md)
- [`CHANGELOG.md`](CHANGELOG.md)

---

Built by Anusha V · https://www.linkedin.com/in/anushav20
