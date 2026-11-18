terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "item" {
  count = 3
  input = "item-${count.index}"
}

output "items" {
  value = [for item in terraform_data.item : item.output]
}
