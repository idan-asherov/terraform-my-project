# project name: two random words
resource "random_pet" "project_name" {
  length = 2
}

# application password: 12 characters, no special characters
resource "random_password" "app_password" {
  length  = 12
  special = false
}

# hello file
resource "local_file" "hello" {
  filename = "${path.module}/output/${var.environment}/hello.txt"
  content  = "Hello again from ${random_pet.project_name.id}"
}

# settings file
resource "local_file" "settings" {
  filename = "${path.module}/output/${var.environment}/settings.json"
  content = jsonencode({
    project     = random_pet.project_name.id
    environment = var.environment
    owner       = var.project_owner
    port        = var.app_port
  })
}

# secret file
resource "local_sensitive_file" "secret" {
  filename        = "${path.module}/output/${var.environment}/secret.txt"
  content         = random_password.app_password.result
  file_permission = "0600"
}

# kubernetes namespace per environment
resource "kubernetes_namespace_v1" "env" {
  metadata {
    name = "${random_pet.project_name.id}-${var.environment}"
  }
}

# kubernetes config map with the app settings
resource "kubernetes_config_map_v1" "app" {
  metadata {
    name      = "app-config"
    namespace = kubernetes_namespace_v1.env.metadata[0].name
  }

  data = {
    environment = var.environment
    owner       = var.project_owner
    port        = tostring(var.app_port)
  }
}
