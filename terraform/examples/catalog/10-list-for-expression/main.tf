terraform {
  required_version = ">= 1.4.0"
}

locals {
  names  = ["api", "worker"]
  labels = [for name in local.names : "app-${name}"]
}

output "labels" {
  value = local.labels
}
