terraform {
  required_version = ">= 1.4.0"
}

variable "project" {
  type    = string
  default = "sample"
}

locals {
  message = "Project ${var.project} is ready for local practice."
}

output "message" {
  value = local.message
}
