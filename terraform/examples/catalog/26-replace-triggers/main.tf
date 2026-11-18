terraform {
  required_version = ">= 1.4.0"
}

variable "revision" {
  type    = string
  default = "v1"
}

resource "terraform_data" "example" {
  input            = "Local value for ${var.revision}"
  triggers_replace = var.revision
}
