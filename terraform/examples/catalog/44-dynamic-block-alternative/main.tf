terraform {
  required_version = ">= 1.4.0"
}

locals {
  services = {
    api = 8081
    web = 8080
  }
  service_records = [for name, port in local.services : { name = name, port = port }]
}

output "service_records" {
  value = local.service_records
}
