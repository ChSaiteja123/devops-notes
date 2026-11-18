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

variable "availability_zone" {
  type        = string
  description = "Availability zone in the selected region."
}

variable "subnet_cidr" {
  type        = string
  description = "Non-overlapping IPv4 CIDR range within the supplied VPC."
  default     = "10.80.1.0/24"
}

resource "aws_subnet" "example" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = false

  tags = {
    Name = "devops-learning-private-subnet"
  }
}

output "subnet_id" {
  value = aws_subnet.example.id
}
