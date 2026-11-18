terraform {
  required_version = ">= 1.4.0"
}

locals {
  names = concat(["api"], ["worker", "scheduler"])
}

output "names" {
  value = local.names
}
