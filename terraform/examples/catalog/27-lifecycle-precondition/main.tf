terraform {
  required_version = ">= 1.4.0"
}

variable "port" {
  type    = number
  default = 8080
}

resource "terraform_data" "example" {
  input = var.port

  lifecycle {
    precondition {
      condition     = var.port >= 1 && var.port <= 65535
      error_message = "port must be between 1 and 65535."
    }
  }
}
