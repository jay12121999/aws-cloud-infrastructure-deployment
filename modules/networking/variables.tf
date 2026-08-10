variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block assigned to the VPC"
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "public_subnet_cidr" {
  description = "IPv4 CIDR block assigned to the public subnet"
  type        = string
  default     = "10.0.1.0/24"

  validation {
    condition     = can(cidrnetmask(var.public_subnet_cidr))
    error_message = "public_subnet_cidr must be a valid IPv4 CIDR block."
  }
}

variable "private_db_subnet_a_cidr" {
  description = "IPv4 CIDR block assigned to private database subnet A"
  type        = string
  default     = "10.0.11.0/24"

  validation {
    condition     = can(cidrnetmask(var.private_db_subnet_a_cidr))
    error_message = "private_db_subnet_a_cidr must be a valid IPv4 CIDR block."
  }
}

variable "private_db_subnet_b_cidr" {
  description = "IPv4 CIDR block assigned to private database subnet B"
  type        = string
  default     = "10.0.12.0/24"

  validation {
    condition     = can(cidrnetmask(var.private_db_subnet_b_cidr))
    error_message = "private_db_subnet_b_cidr must be a valid IPv4 CIDR block."
  }
}

variable "availability_zones" {
  description = "Availability Zones used for the public and private subnets"
  type        = list(string)

  validation {
    condition     = length(var.availability_zones) >= 2
    error_message = "At least two Availability Zones must be supplied."
  }
}