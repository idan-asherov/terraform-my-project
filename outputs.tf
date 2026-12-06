output "project_name" {
  description = "The random project name"
  value       = random_pet.project_name.id
}

output "settings_file" {
  description = "Path of the settings file"
  value       = local_file.settings.filename
}

output "app_password" {
  description = "The application password"
  value       = random_password.app_password.result
  sensitive   = true
}
