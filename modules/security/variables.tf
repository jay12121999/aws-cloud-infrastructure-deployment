variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where security groups will be created"
  type        = string
}

variable "admin_cidr" {
  description = "CIDR allowed to access SSH on the web server"
  type        = string
  default     = "0.0.0.0/0"
}