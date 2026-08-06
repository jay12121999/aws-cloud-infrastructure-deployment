variable "aws_profile" {
  description = "AWS CLI profile used for local Terraform authentication"
  type        = string
  default     = "jayaraj-admin"
}

variable "aws_region" {
  description = "AWS region where the infrastructure will be deployed"
  type        = string
  default     = "eu-west-2"
}

variable "environment" {
  description = "Deployment environment name"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "test", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, test, staging or prod."
  }
}

variable "project_name" {
  description = "Name used to identify project resources"
  type        = string
  default     = "cloudcart"
}
