output "web_security_group_id" {
  description = "Security group ID for web resources"
  value       = aws_security_group.web.id
}

output "database_security_group_id" {
  description = "Security group ID for database resources"
  value       = aws_security_group.database.id
}