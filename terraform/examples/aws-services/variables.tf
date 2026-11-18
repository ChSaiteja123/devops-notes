variable "aws_region" {
  description = "AWS region where the learning resources would be created."
  type        = string
  default     = "ap-south-1"
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name. Set this only in a local, uncommitted tfvars file or on the command line."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9.-]{1,61}[a-z0-9]$", var.bucket_name))
    error_message = "bucket_name must be 3-63 characters, start and end with a letter or digit, and use only lowercase letters, digits, dots, and hyphens."
  }
}

variable "queue_name" {
  description = "Name for the learning SQS queue."
  type        = string
  default     = "devops-learning-queue"

  validation {
    condition     = can(regex("^[A-Za-z0-9_-]{1,80}$", var.queue_name))
    error_message = "queue_name must be 1-80 characters using letters, digits, hyphens, or underscores."
  }
}

variable "topic_name" {
  description = "Name for the learning SNS topic."
  type        = string
  default     = "devops-learning-topic"

  validation {
    condition     = can(regex("^[A-Za-z0-9_-]{1,256}$", var.topic_name))
    error_message = "topic_name must be 1-256 characters using letters, digits, hyphens, or underscores."
  }
}

variable "table_name" {
  description = "Name for the learning DynamoDB table."
  type        = string
  default     = "devops-learning-lessons"

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]{3,255}$", var.table_name))
    error_message = "table_name must be 3-255 characters using letters, digits, underscores, hyphens, or dots."
  }
}
