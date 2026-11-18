terraform {
  required_version = ">= 1.4.0"
}

locals {
  names = ["api", "worker", "scheduler"]
}

output "name_count" {
  value = length(local.names)
}
