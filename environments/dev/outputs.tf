output "aws_account_id" {
  description = "AWS account ID used by Terraform"
  value       = data.aws_caller_identity.current.account_id
  sensitive   = true
}

output "aws_region" {
  description = "AWS region used by Terraform"
  value       = data.aws_region.current.region
}

output "availability_zones" {
  description = "Available Availability Zones in the selected region"
  value       = data.aws_availability_zones.available.names
}

output "name_prefix" {
  description = "Standard resource naming prefix"
  value       = local.name_prefix
}
