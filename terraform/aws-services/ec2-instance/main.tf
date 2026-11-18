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
  description = "Region containing the AMI and network resources."
  default     = "ap-south-1"
}

variable "ami_id" {
  type        = string
  description = "Approved Linux AMI ID for the selected region."
}

variable "subnet_id" {
  type        = string
  description = "Existing subnet ID; use a private subnet."
}

variable "security_group_id" {
  type        = string
  description = "Existing restrictive security group ID."
}

resource "aws_instance" "example" {
  ami                         = var.ami_id
  instance_type               = "t3.micro"
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [var.security_group_id]
  associate_public_ip_address = false

  root_block_device {
    encrypted   = true
    volume_type = "gp3"
    volume_size = 8
  }

  tags = {
    Name = "devops-learning-private-instance"
  }
}

output "instance_id" {
  value = aws_instance.example.id
}
