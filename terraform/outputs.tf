output "application_name" {
  value = var.application_name
}

output "config_file" {
  value = local_file.application_config.filename
}