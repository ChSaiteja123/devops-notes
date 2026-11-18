terraform {
  required_version = ">= 1.4.0"
}

locals {
  settings = { name = "learning-api" }
  port     = try(local.settings.port, 8080)
}

output "port" {
  value = local.port
}
