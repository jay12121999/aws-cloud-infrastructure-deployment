variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "aws_account_id" {
  description = "AWS account ID used to create a globally unique bucket name"
  type        = string
}

variable "aws_region" {
  description = "AWS region used in the bucket name"
  type        = string
}