resource "terraform_data" "learning_example" {
  input = {
    project     = var.project_name
    environment = var.environment
  }
}

module "labels" {
  source = "./modules/labels"

  project_name = var.project_name
  environment  = var.environment
}
