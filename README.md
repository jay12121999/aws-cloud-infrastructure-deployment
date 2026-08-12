# CloudCart — AWS Cloud Infrastructure Deployment

Production-style AWS infrastructure project built using Terraform, GitHub Actions, AWS Systems Manager, and GitHub OIDC authentication.

The project demonstrates how a small web application environment can be provisioned, secured, monitored, and automatically deployed using Infrastructure as Code and modern DevOps practices.

---

## Architecture

CloudCart uses a modular AWS architecture consisting of:

- Custom VPC
- Public web subnet
- Private database subnets across two Availability Zones
- Internet Gateway and route tables
- Amazon EC2 web server
- Nginx
- Amazon RDS PostgreSQL
- Amazon S3
- AWS Systems Manager
- AWS IAM
- Amazon CloudWatch
- Terraform remote state
- GitHub Actions
- GitHub OIDC federation

### Deployment Flow

GitHub Push
→ GitHub Actions
→ GitHub OIDC
→ AWS IAM temporary credentials
→ AWS Systems Manager
→ EC2
→ Nginx
→ CloudCart website

---

## Key Engineering Features

### Infrastructure as Code

The complete AWS environment is provisioned using Terraform.

Infrastructure is separated into reusable modules:

- Networking
- Security
- IAM
- Compute
- Storage
- Database
- Monitoring

This allows individual infrastructure components to be maintained independently.

### Network Architecture

CloudCart runs inside a custom VPC.

The web server is deployed in a public subnet while PostgreSQL is isolated inside private database subnets.

Database connectivity is controlled using security-group-to-security-group rules rather than exposing PostgreSQL publicly.

### Secure EC2 Administration

The EC2 instance uses AWS Systems Manager instead of public SSH administration.

This removes the requirement to expose TCP port 22 for routine server management.

### Database Security

Amazon RDS PostgreSQL is:

- deployed in private subnets
- not publicly accessible
- protected by a dedicated security group
- accessible only from the application security group

### Storage Security

Amazon S3 is configured with:

- Block Public Access
- server-side encryption
- versioning
- lifecycle management

### Monitoring

Amazon CloudWatch monitors infrastructure health using alarms for:

- EC2 high CPU utilization
- EC2 status-check failures
- RDS high CPU utilization
- RDS low storage

### Remote Terraform State

Terraform state is stored in a dedicated Amazon S3 backend rather than on the developer workstation.

The backend provides:

- remote state storage
- encryption
- version history
- state locking

### Keyless GitHub Authentication

GitHub Actions authenticates to AWS using OpenID Connect (OIDC).

No permanent AWS access keys are stored in GitHub.

The IAM trust policy restricts access to the authorised repository and branch.

### Automated CI/CD

Changes to:

`modules/compute/web/`

automatically trigger the GitHub Actions deployment workflow.

The workflow:

1. Checks out the repository
2. Requests temporary AWS credentials using OIDC
3. Discovers the CloudCart EC2 instance
4. Encodes the website artifact
5. Sends the deployment through AWS Systems Manager
6. Updates the Nginx web root
7. Restarts Nginx
8. Verifies the deployment
9. Performs an HTTP health check

---

## Technology Stack

| Category | Technology |
|---|---|
| Cloud | AWS |
| Infrastructure as Code | Terraform |
| Compute | Amazon EC2 |
| Database | Amazon RDS PostgreSQL |
| Storage | Amazon S3 |
| Networking | Amazon VPC |
| Identity | AWS IAM |
| Server Management | AWS Systems Manager |
| Monitoring | Amazon CloudWatch |
| Web Server | Nginx |
| CI/CD | GitHub Actions |
| Authentication | GitHub OIDC |
| Version Control | Git / GitHub |

---

## Project Structure

```text
aws-cloud-infrastructure-deployment/
├── .github/
│   └── workflows/
│       └── deploy-web.yml
├── docs/
│   └── screenshots/
├── environments/
│   └── dev/
├── modules/
│   ├── compute/
│   ├── database/
│   ├── iam/
│   ├── monitoring/
│   ├── networking/
│   ├── security/
│   └── storage/
├── scripts/
├── .gitignore
├── LICENSE
└── README.md