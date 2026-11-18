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

variable "topic_name" {
  type        = string
  description = "SNS topic name."
  default     = "devops-learning-topic"
}

resource "aws_sns_topic" "example" {
  name = var.topic_name
}

output "topic_arn" {
  value = aws_sns_topic.example.arn
}
