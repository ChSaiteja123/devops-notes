terraform {
  required_version = ">= 1.4.0"
}

resource "terraform_data" "instance" {
  count = 2
  input = {
    index = count.index
    name  = "learning-${count.index}"
  }
}

output "instances" {
  value = terraform_data.instance[*].output
}
