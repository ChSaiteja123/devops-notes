terraform {
  required_version = ">= 1.4.0"
}

locals {
  project     = "catalog"
  environment = "dev"
  name        = "${local.project}-${local.environment}"
}

resource "terraform_data" "example" {
  input = local.name
}
