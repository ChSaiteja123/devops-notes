terraform {
  required_version = ">= 1.4.0"
}

locals {
  names = ["api", "worker"]
}

output "joined_names" {
  value = join(",", local.names)
}
