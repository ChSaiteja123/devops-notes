terraform {
  required_version = ">= 1.4.0"
}

variable "sample_tuple" {
  type    = tuple([string, number, bool])
  default = ["web", 8080, true]
}

output "sample_tuple" {
  value = var.sample_tuple
}
