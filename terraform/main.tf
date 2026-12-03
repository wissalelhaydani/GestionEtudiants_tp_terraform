terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

resource "local_file" "application_config" {
  filename = "${path.module}/../application/config.txt"
  content  = "Application : ${var.application_name}"
}