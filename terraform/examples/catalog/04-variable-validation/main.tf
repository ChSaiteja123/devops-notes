terraform {
  required_version = ">= 1.4.0"
}

variable "environment" {
  type    = string
  default = "dev"

  validation {
    condition     = contains(["dev", "test"], var.environment)
    error_message = "Choose dev or test."
  }
}

output "environment" {
  value = var.environment
}
