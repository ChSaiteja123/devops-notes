terraform {
  required_version = ">= 1.4.0"
}

variable "regions" {
  type    = list(string)
  default = ["local-east", "local-west"]
}

output "regions" {
  value = var.regions
}
