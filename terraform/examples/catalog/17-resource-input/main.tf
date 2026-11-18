terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "settings" {
  input = {
    app_name = "learning-web"
    port     = 8080
    enabled  = true
  }
}

output "settings" {
  value = terraform_data.settings.output
}
