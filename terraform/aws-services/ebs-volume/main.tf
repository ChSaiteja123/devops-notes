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
  description = "Region containing the target availability zone."
  default     = "ap-south-1"
}

variable "availability_zone" {
  type        = string
  description = "Availability zone for this unattached volume."
}

resource "aws_ebs_volume" "example" {
  availability_zone = var.availability_zone
  size              = 1
  type              = "gp3"
  encrypted         = true

  tags = {
    Name = "devops-learning-encrypted-volume"
  }
}

output "volume_id" {
  value = aws_ebs_volume.example.id
}
