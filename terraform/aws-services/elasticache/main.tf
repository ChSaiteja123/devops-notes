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
  description = "Region containing the subnet group and security group."
  default     = "ap-south-1"
}

variable "subnet_group_name" {
  type        = string
  description = "Existing ElastiCache subnet group name."
}

variable "security_group_ids" {
  type        = list(string)
  description = "Existing restrictive security group IDs."
}

resource "aws_elasticache_cluster" "example" {
  cluster_id           = "devops-learning-cache"
  engine               = "memcached"
  node_type            = "cache.t3.micro"
  num_cache_nodes      = 1
  parameter_group_name = "default.memcached1.6"
  subnet_group_name    = var.subnet_group_name
  security_group_ids   = var.security_group_ids
}

output "cache_address" {
  value = aws_elasticache_cluster.example.cluster_address
}
