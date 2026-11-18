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

resource "aws_ssm_parameter" "example" {
  name        = "/devops-learning/example-mode"
  description = "Non-sensitive learning example parameter"
  type        = "String"
  value       = "training"
  tier        = "Standard"
}

output "parameter_name" {
  value = aws_ssm_parameter.example.name
}
