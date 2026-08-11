# Cost Considerations

This environment is designed as a small development and portfolio deployment.

Potential billable services include:

- Amazon EC2
- Amazon RDS
- Amazon S3
- Secrets Manager
- CloudWatch
- EBS

The design intentionally avoids several higher-cost components:

- NAT Gateway
- Application Load Balancer
- Multi-AZ RDS
- Elastic IP
- Large EC2 instances

## Development Configuration

EC2:

- t3.micro
- 8 GB gp3 EBS

RDS:

- db.t3.micro
- 20 GB gp3 storage
- Single-AZ

S3:

- Small application storage workload

## Cost Control

AWS Billing and Cost Management should be checked regularly.

The development environment can be destroyed when not required:

```bash
cd environments/dev
terraform destroy