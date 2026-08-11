locals {
  name_prefix = "${var.project_name}-${var.environment}"

  bucket_name = lower(
    "${var.project_name}-${var.environment}-${var.aws_account_id}-${var.aws_region}"
  )
}

resource "aws_s3_bucket" "app" {
  bucket = local.bucket_name

  tags = {
    Name = "${local.name_prefix}-app-storage"
    Tier = "Storage"
  }
}

resource "aws_s3_bucket_public_access_block" "app" {
  bucket = aws_s3_bucket.app.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "app" {
  bucket = aws_s3_bucket.app.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "app" {
  bucket = aws_s3_bucket.app.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "app" {
  bucket = aws_s3_bucket.app.id

  depends_on = [
    aws_s3_bucket_versioning.app
  ]

  rule {
    id     = "manage-old-versions"
    status = "Enabled"

    filter {}

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}