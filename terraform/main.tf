terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

# Ressource 1 : fichier application
resource "local_file" "application" {
  filename = "application.txt"

  content = <<-EOT
    Application : ${var.application_name}
    Version : ${var.app_version}
    Environnement : ${var.environment}
  EOT
}

# Ressource 2 : fichier database
resource "local_file" "database" {
  filename = "database.txt"

  content = "Base de données : StudentsDB"
}

# Ressource 3 : fichier configuration
resource "local_file" "configuration" {
  filename = "configuration.txt"

  content = "Environnement : ${var.environment}"
}