terraform {
  required_version = ">= 1.4.0"
}

locals {
  parts = split("/", "devops/terraform/local")
}

output "parts" {
  value = local.parts
}
