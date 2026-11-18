terraform {
  required_version = ">= 1.4.0"
}

locals {
  normalized = upper("learning")
}

output "normalized" {
  value = local.normalized
}
