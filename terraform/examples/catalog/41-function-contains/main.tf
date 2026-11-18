terraform {
  required_version = ">= 1.4.0"
}

locals {
  supported = ["dev", "test"]
}

output "test_supported" {
  value = contains(local.supported, "test")
}
