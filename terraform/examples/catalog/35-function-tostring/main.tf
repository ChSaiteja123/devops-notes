terraform {
  required_version = ">= 1.4.0"
}

locals {
  port_text = tostring(8080)
}

output "port_text" {
  value = local.port_text
}
