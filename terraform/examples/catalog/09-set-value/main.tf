terraform {
  required_version = ">= 1.4.0"
}

variable "unique_names" {
  type    = set(string)
  default = ["alpha", "beta", "alpha"]
}

output "unique_names" {
  value = var.unique_names
}
