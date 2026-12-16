# AWS Terraform Infrastructure
[![Terraform CI](https://github.com/devops-Nikita/aws-terraform-infrastructure/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/devops-Nikita/aws-terraform-infrastructure/actions/workflows/terraform-ci.yml)

Modular Terraform code for a two-tier web application on AWS: a VPC, an Application Load Balancer, an EC2 web server and a MySQL database on RDS. It has separate `dev` and `prod` environments built from the same modules.

> > **Status:** Validated with `terraform fmt`, `terraform validate`, `tflint` and `checkov` on every push (see Actions). Written from patterns I use in production work; not applied to a live AWS account, to avoid cloud costs..

## Architecture

```mermaid
flowchart TB
    Internet((Internet)) --> ALB

    subgraph VPC["VPC (dev 10.0.0.0/16, prod 10.1.0.0/16)"]
        subgraph Public["Public subnets - 2 AZs"]
            ALB["Application Load Balancer"]
            NAT["NAT Gateway (prod only)"]
        end
        subgraph Private["Private subnets - 2 AZs"]
            EC2["EC2: Amazon Linux 2023 + Nginx"]
            RDS[("RDS MySQL")]
        end
    end

    ALB -->|HTTP 80| EC2
    EC2 -->|MySQL 3306| RDS
    EC2 -.->|outbound via| NAT
```

In `dev` the EC2 instance sits in a public subnet to avoid NAT Gateway cost. In `prod` it sits in a private subnet.

## Repository structure

```
.
├── modules/
│   ├── vpc/    # VPC, subnets, route tables, Internet Gateway, optional NAT Gateway
│   ├── ec2/    # Instance, security group, SSM role (no SSH)
│   ├── alb/    # Load balancer, target group, listener, security group
│   └── rds/    # MySQL, subnet group, security group, Secrets Manager password
├── envs/
│   ├── dev/    # Low-cost settings
│   └── prod/   # NAT, Multi-AZ RDS, private app server
└── docs/
```

## Dev vs prod

| Setting | Dev | Prod |
|---|---|---|
| VPC range | 10.0.0.0/16 | 10.1.0.0/16 |
| NAT Gateway | Off | On |
| EC2 placement | Public subnet | Private subnet |
| Instance size | t3.micro | t3.small |
| RDS | Single AZ, 1-day backups | Multi-AZ, 14-day backups, deletion protection |

## Design decisions

- **No SSH access:** the instance is managed through SSM Session Manager, so port 22 is never open and there are no key pairs to lose.
- **Least-privilege networking:** the instance accepts HTTP only from the ALB security group, and the database accepts MySQL only from the instance security group.
- **No passwords in code:** RDS uses `manage_master_user_password`, so AWS stores the password in Secrets Manager and it stays out of the state file.
- **Encryption and hardening:** encrypted EBS and RDS storage, IMDSv2 required on EC2.
- **Reusable modules:** each environment calls the same modules with different inputs.
- **Consistent tagging:** `default_tags` in the provider tags every resource.

## Validate locally

No AWS account is needed:

```bash
terraform fmt -recursive
cd envs/dev
terraform init
terraform validate
```

## Limitations and next steps

- Add a remote backend (S3 with state locking) and separate state per environment.
- Add an HTTPS listener with an ACM certificate, and redirect HTTP to HTTPS.
- Add auto scaling instead of a single instance.
- Add CloudWatch alarms for the ALB, EC2 and RDS.
- Run the CI checks on every push with GitHub Actions.
- Production would use least-privilege IAM roles for the deployment pipeline.