terraform {
  required_version = ">= 1.4.0"
}

variable "is_production" {
  type    = bool
  default = false
}

locals {
  tier = var.is_production ? "production-like" : "learning"
}

output "tier" {
  value = local.tier
}
