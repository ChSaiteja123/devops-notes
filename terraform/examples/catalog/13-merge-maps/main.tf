terraform {
  required_version = ">= 1.4.0"
}

locals {
  defaults = { owner = "learner", environment = "dev" }
  overrides = { environment = "test" }
  settings = merge(local.defaults, local.overrides)
}

output "settings" {
  value = local.settings
}
