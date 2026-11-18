terraform {
  required_version = ">= 1.4.0"
}

locals {
  project     = "training"
  environment = "test"
  prefix      = "${local.project}-${local.environment}"
  names       = { api = "${local.prefix}-api", web = "${local.prefix}-web" }
}

output "names" {
  value = local.names
}
