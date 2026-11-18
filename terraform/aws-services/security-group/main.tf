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
  description = "Region containing the existing VPC."
  default     = "ap-south-1"
}

variable "vpc_id" {
  type        = string
  description = "ID of an existing VPC."
}

resource "aws_security_group" "example" {
  name        = "devops-learning-locked-down"
  description = "Learning example with no ingress rules"
  vpc_id      = var.vpc_id
}

output "security_group_id" {
  value = aws_security_group.example.id
}
