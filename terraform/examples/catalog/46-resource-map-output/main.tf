terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "service" {
  for_each = { api = 8081, web = 8080 }
  input    = { name = each.key, port = each.value }
}

output "services" {
  value = { for name, item in terraform_data.service : name => item.output }
}
