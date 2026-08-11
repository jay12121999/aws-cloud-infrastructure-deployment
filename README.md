# CloudCart — Secure AWS Infrastructure Deployment

CloudCart is a portfolio infrastructure project demonstrating how a secure AWS environment can be provisioned and managed using Terraform.

The project focuses on Infrastructure as Code, network segmentation, IAM, secure compute, managed databases, encrypted storage and infrastructure monitoring.

## Architecture

The environment includes:

- Custom Amazon VPC
- Public application subnet
- Private database subnets across two Availability Zones
- Internet Gateway
- Amazon EC2 web server
- Amazon RDS PostgreSQL
- Amazon S3
- AWS IAM
- AWS Systems Manager
- Amazon CloudWatch
- Terraform

Detailed architecture:

[Architecture Documentation](docs/architecture.md)

## Infrastructure Modules

```text
modules/
├── networking/
├── security/
├── iam/
├── compute/
├── storage/
├── database/
└── monitoring/