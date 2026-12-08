output "application_file" {
  value = local_file.application.filename
}

output "database_file" {
  value = local_file.database.filename
}

output "configuration_file" {
  value = local_file.configuration.filename
}