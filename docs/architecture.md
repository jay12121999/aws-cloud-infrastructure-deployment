# CloudCart AWS Architecture

CloudCart is a Terraform-managed AWS environment designed to demonstrate secure, modular and reproducible cloud infrastructure.

## Architecture

```mermaid
flowchart TD

    Internet[Internet]

    IGW[Internet Gateway]

    subgraph VPC["CloudCart VPC - 10.0.0.0/16"]

        subgraph Public["Public Subnet - eu-west-2a"]
            EC2[EC2 Web Server]
        end

        subgraph PrivateA["Private DB Subnet A - eu-west-2a"]
            RDS[(RDS PostgreSQL)]
        end

        subgraph PrivateB["Private DB Subnet B - eu-west-2b"]
        end

        S3[(Amazon S3)]

    end

    CW[Amazon CloudWatch]
    IAM[IAM + Systems Manager]

    Internet --> IGW
    IGW --> EC2

    EC2 -->|TCP 5432| RDS

    EC2 --> S3

    IAM --> EC2

    EC2 --> CW
    RDS --> CW