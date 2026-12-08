
variable "application_name" {
  type    = string
  default = "GestionEtudiants"
}

variable "app_version" {
  type    = string
  default = "1.0.0"
}

variable "environment" {
  type    = string
  default = "development"

  validation {
    condition = contains(
      ["development", "testing", "production"],
      var.environment
    )
    error_message = "Environnement non autorisé."
  }
}
