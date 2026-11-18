locals {
  labels = {
    "app.kubernetes.io/part-of" = var.project_name
    "environment"               = var.environment
  }
}
