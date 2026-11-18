terraform {
  required_version = ">= 1.4.0"
}

variable "labels" {
  type = map(string)
  default = {
    owner       = "learner"
    environment = "dev"
  }
}

output "owner" {
  value = var.labels["owner"]
}
