terraform {
  required_version = ">= 1.4.0"
}

variable "custom_name" {
  type    = string
  default = ""
}

locals {
  name = coalesce(var.custom_name, "default-learning-name")
}

output "name" {
  value = local.name
}
