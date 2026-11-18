terraform {
  required_version = ">= 1.4.0"
}

locals {
  ports = {
    web = 8080
    api = 8081
  }
  descriptions = { for name, port in local.ports : name => "port-${port}" }
}

output "descriptions" {
  value = local.descriptions
}
