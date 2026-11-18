terraform {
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

variable "aws_region" {
  type        = string
  description = "Home region for the multi-region trail."
  default     = "ap-south-1"
}

variable "trail_bucket_name" {
  type        = string
  description = "Existing S3 bucket with an appropriate CloudTrail bucket policy."
}

resource "aws_cloudtrail" "example" {
  name                          = "devops-learning-trail"
  s3_bucket_name                = var.trail_bucket_name
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_logging                = false
}

output "trail_arn" {
  value = aws_cloudtrail.example.arn
}
