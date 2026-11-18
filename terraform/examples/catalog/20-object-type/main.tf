terraform {
  required_version = ">= 1.4.0"
}

variable "service" {
  type = object({
    name = string
    port = number
  })
  default = {
    name = "learning-api"
    port = 8081
  }
}

output "service" {
  value = var.service
}
