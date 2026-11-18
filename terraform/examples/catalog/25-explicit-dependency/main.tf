terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "first" {
  input = "first local resource"
}

resource "terraform_data" "second" {
  input      = "second local resource"
  depends_on = [terraform_data.first]
}
