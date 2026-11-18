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

resource "aws_cloudwatch_log_group" "example" {
  name              = "/learning/devops-example"
  retention_in_days = 7
}

output "log_group_name" {
  value = aws_cloudwatch_log_group.example.name
}
