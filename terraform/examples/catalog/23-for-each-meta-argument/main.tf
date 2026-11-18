terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "environment" {
  for_each = toset(["dev", "test"])
  input    = { name = each.key }
}

output "environments" {
  value = { for name, item in terraform_data.environment : name => item.output }
}
