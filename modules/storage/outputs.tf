output "bucket_id" {
  description = "ID of the CloudCart application S3 bucket"
  value       = aws_s3_bucket.app.id
}

output "bucket_arn" {
  description = "ARN of the CloudCart application S3 bucket"
  value       = aws_s3_bucket.app.arn
}

output "bucket_name" {
  description = "Name of the CloudCart application S3 bucket"
  value       = aws_s3_bucket.app.bucket
}