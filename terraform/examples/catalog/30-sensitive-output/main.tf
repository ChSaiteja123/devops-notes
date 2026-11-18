terraform {
  required_version = ">= 1.4.0"
}

variable "practice_value" {
  type      = string
  sensitive = true
  default   = "throwaway-only"
}

output "masked_value" {
  value     = var.practice_value
  sensitive = true
}
