terraform {
  required_version = ">= 1.4.0"
}

locals {
  groups = [["api", "web"], ["worker"]]
}

output "all_names" {
  value = flatten(local.groups)
}
