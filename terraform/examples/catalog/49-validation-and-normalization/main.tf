terraform {
  required_version = ">= 1.4.0"
}

variable "project_name" {
  type    = string
  default = "Learning-App"

  validation {
    condition     = length(trimspace(var.project_name)) > 0
    error_message = "project_name must not be empty."
  }
}

locals {
  normalized_name = lower(replace(trimspace(var.project_name), " ", "-"))
}

output "normalized_name" {
  value = local.normalized_name
}
