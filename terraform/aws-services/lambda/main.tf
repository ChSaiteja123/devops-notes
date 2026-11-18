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

variable "execution_role_arn" {
  type        = string
  description = "ARN of an existing least-privilege Lambda execution role."
}

variable "deployment_package" {
  type        = string
  description = "Path to a reviewed ZIP package containing index.handler."
  default     = "function.zip"
}

resource "aws_lambda_function" "example" {
  function_name    = "devops-learning-function"
  role             = var.execution_role_arn
  runtime          = "python3.12"
  handler          = "index.handler"
  filename         = var.deployment_package
  source_code_hash = filebase64sha256(var.deployment_package)
  timeout          = 5
  memory_size      = 128
}

output "function_arn" {
  value = aws_lambda_function.example.arn
}
