terraform {
  required_version = ">= 1.4.0"
}

variable "replica_count" {
  type    = number
  default = 2
}

output "replica_count" {
  value = var.replica_count
}
