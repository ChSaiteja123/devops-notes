terraform {
  required_version = ">= 1.4.0"
}

locals {
  unique_names = toset(["api", "worker", "api"])
}

output "unique_names" {
  value = local.unique_names
}
