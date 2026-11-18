terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "example" {
  input = "ready"

  lifecycle {
    postcondition {
      condition     = self.output == "ready"
      error_message = "The local result must equal ready."
    }
  }
}
