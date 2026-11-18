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
  description = "AWS provider region; Route 53 is a global service."
  default     = "ap-south-1"
}

variable "hosted_zone_id" {
  type        = string
  description = "ID of a test hosted zone you control."
}

variable "record_name" {
  type        = string
  description = "DNS record name in the test zone."
}

variable "record_target" {
  type        = string
  description = "DNS target for the example CNAME."
}

resource "aws_route53_record" "example" {
  zone_id = var.hosted_zone_id
  name    = var.record_name
  type    = "CNAME"
  ttl     = 60
  records = [var.record_target]
}

output "record_fqdn" {
  value = aws_route53_record.example.fqdn
}
