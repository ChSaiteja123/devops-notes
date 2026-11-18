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

resource "aws_secretsmanager_secret" "example" {
  name                    = "devops-learning/placeholder-metadata"
  description             = "Metadata-only learning example; no secret value is attached."
  recovery_window_in_days = 30
}

output "secret_arn" {
  value = aws_secretsmanager_secret.example.arn
}
