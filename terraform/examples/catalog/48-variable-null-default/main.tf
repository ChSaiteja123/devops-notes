terraform {
  required_version = ">= 1.4.0"
}

variable "description" {
  type    = string
  default = null
}

locals {
  effective_description = var.description == null ? "Default learning description" : var.description
}

output "description" {
  value = local.effective_description
}
