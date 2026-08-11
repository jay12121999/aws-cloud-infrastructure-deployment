variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "ec2_instance_id" {
  description = "EC2 instance ID monitored by CloudWatch"
  type        = string
}

variable "db_instance_id" {
  description = "RDS DB instance identifier monitored by CloudWatch"
  type        = string
}