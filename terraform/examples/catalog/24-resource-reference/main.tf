terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "source" {
  input = "source value"
}

resource "terraform_data" "consumer" {
  input = terraform_data.source.output
}

output "consumer_value" {
  value = terraform_data.consumer.output
}
