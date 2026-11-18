terraform {
  required_version = ">= 1.4.0"
}

variable "optional_note" {
  type    = string
  default = null
}

output "note_is_set" {
  value = var.optional_note != null
}
