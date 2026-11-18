terraform {
  required_version = ">= 1.4.0"
}

variable "environment" {
  type    = string
  default = "dev"

  validation {
    condition     = contains(["dev", "test"], var.environment)
    error_message = "environment must be dev or test."
  }
}

locals {
  project = "catalog-review"
  labels  = { project = local.project, environment = var.environment }
}

resource "terraform_data" "review" {
  input = local.labels
}

output "result" {
  value = terraform_data.review.output
}
