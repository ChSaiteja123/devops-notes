terraform {
  required_version = ">= 1.4.0"
}

variable "practice_token" {
  description = "Use only a throwaway value; Terraform state can still contain it."
  type        = string
  sensitive   = true
  default     = "replace-with-throwaway-value"
}

resource "terraform_data" "example" {
  input = "A sensitive input is marked but is not a secret store."
}
