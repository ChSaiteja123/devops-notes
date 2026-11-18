terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "learning" {
  bucket        = var.bucket_name
  force_destroy = false

  tags = {
    Purpose     = "devops-learning"
    Environment = "lab"
  }
}

resource "aws_s3_bucket_ownership_controls" "learning" {
  bucket = aws_s3_bucket.learning.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_public_access_block" "learning" {
  bucket                  = aws_s3_bucket.learning.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "learning" {
  bucket = aws_s3_bucket.learning.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "learning" {
  bucket = aws_s3_bucket.learning.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_sqs_queue" "learning" {
  name                       = var.queue_name
  message_retention_seconds  = 345600
  visibility_timeout_seconds = 30
  sqs_managed_sse_enabled    = true

  tags = {
    Purpose     = "devops-learning"
    Environment = "lab"
  }
}

resource "aws_sns_topic" "learning" {
  name = var.topic_name

  tags = {
    Purpose     = "devops-learning"
    Environment = "lab"
  }
}

resource "aws_dynamodb_table" "learning" {
  name         = var.table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "lesson_id"

  attribute {
    name = "lesson_id"
    type = "S"
  }

  tags = {
    Purpose     = "devops-learning"
    Environment = "lab"
  }
}
