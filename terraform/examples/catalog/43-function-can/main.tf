terraform {
  required_version = ">= 1.4.0"
}

locals {
  settings = { port = 8080 }
}

output "has_port" {
  value = can(local.settings.port)
}
