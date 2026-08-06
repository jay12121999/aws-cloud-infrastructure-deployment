# Secure AWS Cloud Infrastructure Deployment

This project demonstrates the design and deployment of a secure AWS cloud environment using Terraform and GitHub Actions.

## Business scenario

CloudCart is a fictional e-commerce company requiring secure, repeatable and maintainable AWS infrastructure for a web application.

## Planned architecture

- Custom Amazon VPC
- Public web subnet
- Private database subnets across two Availability Zones
- Internet Gateway and route tables
- Amazon EC2 web server
- Amazon RDS PostgreSQL database
- Amazon S3 storage
- IAM roles and least-privilege access
- Amazon CloudWatch monitoring
- AWS Budgets cost controls

## DevOps tools

- Terraform
- Git
- GitHub
- GitHub Actions
- AWS CLI
- Visual Studio Code

## Security objectives

- Keep the database inaccessible from the public internet
- Use security groups for network segmentation
- Encrypt S3 and RDS storage
- Use IAM roles instead of embedded credentials
- Authenticate GitHub Actions through AWS OIDC
- Exclude Terraform state and secrets from Git

## Project status

Project repository and local development environment setup in progress.
