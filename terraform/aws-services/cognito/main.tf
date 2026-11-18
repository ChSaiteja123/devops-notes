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

resource "aws_cognito_user_pool" "example" {
  name = "devops-learning-users"

  admin_create_user_config {
    allow_admin_create_user_only = true
  }
}

output "user_pool_id" {
  value = aws_cognito_user_pool.example.id
}
