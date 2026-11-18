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
  description = "ARN of an existing least-privilege Step Functions role."
}

resource "aws_sfn_state_machine" "example" {
  name     = "devops-learning-pass-workflow"
  role_arn = var.execution_role_arn
  type     = "STANDARD"

  definition = jsonencode({
    Comment = "A no-op learning workflow."
    StartAt = "Complete"
    States = {
      Complete = {
        Type = "Pass"
        End  = true
      }
    }
  })
}

output "state_machine_arn" {
  value = aws_sfn_state_machine.example.arn
}
