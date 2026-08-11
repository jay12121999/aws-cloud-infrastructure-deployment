# Security Design

The CloudCart infrastructure follows several AWS security principles.

## Network Segmentation

The application server runs inside a public subnet.

The PostgreSQL database runs inside private database subnets and is configured with:

- `publicly_accessible = false`
- No direct internet route
- Database security group restricting PostgreSQL access

## Security Groups

### Web Security Group

Inbound:

- TCP 80 from the internet
- TCP 443 from the internet

SSH port 22 is not exposed.

Administrative access is intended through AWS Systems Manager.

### Database Security Group

Inbound:

- TCP 5432
- Source: Web Security Group only

The database is therefore not reachable directly from the public internet.

## EC2 Security

The EC2 instance uses:

- IMDSv2
- Encrypted root EBS volume
- IAM instance profile
- AWS Systems Manager
- No SSH key requirement

## IAM

The EC2 instance uses a dedicated IAM role.

The role includes:

- `AmazonSSMManagedInstanceCore`

This allows EC2 administration through Systems Manager without exposing SSH.

## S3

The S3 configuration includes:

- Block Public Access
- Versioning
- Server-side encryption
- Lifecycle management

## RDS

The PostgreSQL database uses:

- Encrypted storage
- Private subnets
- Restricted security group access
- AWS-managed master password
- Secrets Manager integration

## Terraform

Sensitive Terraform artifacts are excluded from version control:

- `.terraform/`
- `terraform.tfstate`
- `terraform.tfstate.*`
- `*.tfvars`
- `tfplan`