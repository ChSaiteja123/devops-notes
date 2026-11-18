terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

variable "aws_region" {
  type        = string
  description = "AWS region for this example."
  default     = "ap-south-1"
}

variable "db_password" {
  type        = string
  description = "Disposable lab password. Pass securely; never commit it."
  sensitive   = true
}

resource "aws_db_instance" "example" {
  identifier                 = "devops-learning-mysql"
  engine                     = "mysql"
  engine_version             = "8.0"
  instance_class             = "db.t3.micro"
  allocated_storage          = 20
  storage_type               = "gp3"
  storage_encrypted          = true
  db_name                    = "learning"
  username                   = "learning_admin"
  password                   = var.db_password
  backup_retention_period    = 7
  publicly_accessible        = false
  deletion_protection        = true
  skip_final_snapshot        = false
  final_snapshot_identifier  = "devops-learning-final"
  auto_minor_version_upgrade = true
}

output "db_endpoint" {
  value = aws_db_instance.example.address
}
