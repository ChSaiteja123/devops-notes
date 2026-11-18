terraform {
  required_version = ">= 1.4.0"
}

locals {
  ports = { web = 8080 }
  api_port = lookup(local.ports, "api", 8081)
}

output "api_port" {
  value = local.api_port
}
