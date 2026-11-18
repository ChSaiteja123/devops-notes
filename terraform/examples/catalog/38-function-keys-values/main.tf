terraform {
  required_version = ">= 1.4.0"
}

locals {
  ports = { api = 8081, web = 8080 }
}

output "service_names" {
  value = keys(local.ports)
}

output "service_ports" {
  value = values(local.ports)
}
