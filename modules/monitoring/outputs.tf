output "ec2_high_cpu_alarm_name" {
  description = "CloudWatch alarm monitoring EC2 CPU"
  value       = aws_cloudwatch_metric_alarm.ec2_high_cpu.alarm_name
}

output "ec2_status_check_alarm_name" {
  description = "CloudWatch alarm monitoring EC2 status checks"
  value       = aws_cloudwatch_metric_alarm.ec2_status_check.alarm_name
}

output "rds_high_cpu_alarm_name" {
  description = "CloudWatch alarm monitoring RDS CPU"
  value       = aws_cloudwatch_metric_alarm.rds_high_cpu.alarm_name
}
output "rds_low_storage_alarm_name" {
  description = "CloudWatch alarm monitoring RDS free storage"
  value       = aws_cloudwatch_metric_alarm.rds_low_storage.alarm_name
}