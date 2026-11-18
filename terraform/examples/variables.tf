variable "project_name" {
  description = "Short lowercase project identifier."
  type        = string
  default     = "devops-lab"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{0,30}[a-z0-9]$", var.project_name))
    error_message = "project_name must be a 2-32 character lowercase name containing letters, digits, or hyphens."
  }
}

variable "environment" {
  description = "Learning environment name."
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "test"], var.environment)
    error_message = "environment must be dev or test."
  }
}
