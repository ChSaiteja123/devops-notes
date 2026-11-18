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
  description = "Region containing the EKS subnets and role."
  default     = "ap-south-1"
}

variable "cluster_role_arn" {
  type        = string
  description = "ARN of a pre-created least-privilege EKS cluster IAM role."
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "At least two private subnet IDs in different availability zones."
}

resource "aws_eks_cluster" "example" {
  name     = "devops-learning-private-cluster"
  role_arn = var.cluster_role_arn
  version  = "1.33"

  vpc_config {
    subnet_ids              = var.private_subnet_ids
    endpoint_public_access  = false
    endpoint_private_access = true
  }
}

output "cluster_arn" {
  value = aws_eks_cluster.example.arn
}
