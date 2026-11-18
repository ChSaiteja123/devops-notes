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
  description = "AWS region for this example."
  default     = "ap-south-1"
}

variable "queue_name" {
  type        = string
  description = "SQS queue name."
  default     = "devops-learning-queue"
}

resource "aws_sqs_queue" "example" {
  name                       = var.queue_name
  sqs_managed_sse_enabled    = true
  message_retention_seconds  = 345600
  visibility_timeout_seconds = 30
}

output "queue_url" {
  value = aws_sqs_queue.example.url
}
