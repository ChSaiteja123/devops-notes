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

resource "aws_cloudwatch_event_rule" "example" {
  name                = "devops-learning-disabled-schedule"
  description         = "Disabled schedule example with no target"
  schedule_expression = "rate(5 minutes)"
  is_enabled          = false
}

output "rule_arn" {
  value = aws_cloudwatch_event_rule.example.arn
}
