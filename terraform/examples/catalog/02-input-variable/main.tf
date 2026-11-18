terraform {
  required_version = ">= 1.4.0"
}

variable "project_name" {
  type    = string
  default = "learning-project"
}

resource "terraform_data" "example" {
  input = var.project_name
}
