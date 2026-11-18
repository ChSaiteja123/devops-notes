output "example_payload" {
  description = "Input stored in the local terraform_data example resource."
  value       = terraform_data.learning_example.output
}

output "labels" {
  description = "Labels returned by the local child module."
  value       = module.labels.labels
}
