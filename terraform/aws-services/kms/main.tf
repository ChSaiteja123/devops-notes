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

resource "aws_kms_key" "example" {
  description             = "DevOps learning key example"
  deletion_window_in_days = 30
  enable_key_rotation     = true
}

output "key_arn" {
  value = aws_kms_key.example.arn
}
