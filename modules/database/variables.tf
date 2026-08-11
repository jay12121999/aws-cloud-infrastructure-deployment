variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs used by RDS"
  type        = list(string)
}

variable "database_security_group_id" {
  description = "Security group attached to RDS"
  type        = string
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "db_name" {
  description = "Initial PostgreSQL database name"
  type        = string
  default     = "cloudcart"
}

variable "db_username" {
  description = "PostgreSQL administrator username"
  type        = string
  default     = "cloudcartadmin"
}