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

resource "aws_apigatewayv2_api" "example" {
  name          = "devops-learning-http-api"
  protocol_type = "HTTP"
  description   = "Learning API Gateway example with no routes or integrations."
}

output "api_id" {
  value = aws_apigatewayv2_api.example.id
}
