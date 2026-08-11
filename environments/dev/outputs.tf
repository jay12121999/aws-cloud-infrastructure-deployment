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
output "web_instance_id" {
  description = "ID of the CloudCart EC2 web server"
  value       = module.compute.instance_id
}

output "web_public_ip" {
  description = "Public IPv4 address of the CloudCart EC2 web server"
  value       = module.compute.public_ip
}

output "web_public_dns" {
  description = "Public DNS name of the CloudCart EC2 web server"
  value       = module.compute.public_dns
}

output "web_private_ip" {
  description = "Private IPv4 address of the CloudCart EC2 web server"
  value       = module.compute.private_ip
}
output "storage_bucket_name" {
  description = "Name of the CloudCart S3 storage bucket"
  value       = module.storage.bucket_name
}

output "storage_bucket_arn" {
  description = "ARN of the CloudCart S3 storage bucket"
  value       = module.storage.bucket_arn
}
output "database_endpoint" {
  description = "CloudCart PostgreSQL endpoint"
  value       = module.database.db_endpoint
}

output "database_port" {
  description = "CloudCart PostgreSQL port"
  value       = module.database.db_port
}

output "database_name" {
  description = "CloudCart PostgreSQL database name"
  value       = module.database.db_name
}