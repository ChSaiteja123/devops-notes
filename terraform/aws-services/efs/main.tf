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

resource "aws_efs_file_system" "example" {
  creation_token = "devops-learning-efs"
  encrypted      = true

  tags = {
    Name = "devops-learning-efs"
  }
}

output "file_system_id" {
  value = aws_efs_file_system.example.id
}
