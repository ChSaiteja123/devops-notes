terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "example" {
  input = {
    topic = "outputs"
    local = true
  }
}

output "resource_result" {
  value = terraform_data.example.output
}
