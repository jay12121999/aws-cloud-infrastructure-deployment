locals {
  name_prefix = "${var.project_name}-${var.environment}"
}

resource "aws_cloudwatch_metric_alarm" "ec2_high_cpu" {
  alarm_name          = "${local.name_prefix}-ec2-high-cpu"
  alarm_description   = "EC2 CPU utilization is above 80 percent"
  comparison_operator = "GreaterThanThreshold"

  evaluation_periods  = 2
  datapoints_to_alarm = 2

  metric_name = "CPUUtilization"
  namespace   = "AWS/EC2"

  period    = 300
  statistic = "Average"
  threshold = 80

  treat_missing_data = "missing"

  dimensions = {
    InstanceId = var.ec2_instance_id
  }

  tags = {
    Name = "${local.name_prefix}-ec2-high-cpu"
    Tier = "Monitoring"
  }
}

resource "aws_cloudwatch_metric_alarm" "ec2_status_check" {
  alarm_name          = "${local.name_prefix}-ec2-status-check-failed"
  alarm_description   = "EC2 instance or system status check has failed"
  comparison_operator = "GreaterThanOrEqualToThreshold"

  evaluation_periods  = 2
  datapoints_to_alarm = 2

  metric_name = "StatusCheckFailed"
  namespace   = "AWS/EC2"

  period    = 60
  statistic = "Maximum"
  threshold = 1

  treat_missing_data = "missing"

  dimensions = {
    InstanceId = var.ec2_instance_id
  }

  tags = {
    Name = "${local.name_prefix}-ec2-status-check-failed"
    Tier = "Monitoring"
  }
}

resource "aws_cloudwatch_metric_alarm" "rds_high_cpu" {
  alarm_name          = "${local.name_prefix}-rds-high-cpu"
  alarm_description   = "RDS CPU utilization is above 80 percent"
  comparison_operator = "GreaterThanThreshold"

  evaluation_periods  = 2
  datapoints_to_alarm = 2

  metric_name = "CPUUtilization"
  namespace   = "AWS/RDS"

  period    = 300
  statistic = "Average"
  threshold = 80

  treat_missing_data = "missing"

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }

  tags = {
    Name = "${local.name_prefix}-rds-high-cpu"
    Tier = "Monitoring"
  }
}
resource "aws_cloudwatch_metric_alarm" "rds_low_storage" {
  alarm_name        = "${local.name_prefix}-rds-low-storage"
  alarm_description = "RDS free storage is below 5 GB"

  comparison_operator = "LessThanThreshold"

  evaluation_periods  = 2
  datapoints_to_alarm = 2

  metric_name = "FreeStorageSpace"
  namespace   = "AWS/RDS"

  period    = 300
  statistic = "Average"

  # FreeStorageSpace is measured in bytes.
  # 5 GiB = 5 * 1024 * 1024 * 1024
  threshold = 5368709120

  treat_missing_data = "missing"

  dimensions = {
    DBInstanceIdentifier = var.db_instance_id
  }

  tags = {
    Name = "${local.name_prefix}-rds-low-storage"
    Tier = "Monitoring"
  }
}