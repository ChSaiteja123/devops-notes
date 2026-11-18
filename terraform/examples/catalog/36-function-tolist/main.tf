terraform {
  required_version = ">= 1.4.0"
}

locals {
  names = tolist(toset(["api", "worker"]))
}

output "names" {
  value = local.names
}
