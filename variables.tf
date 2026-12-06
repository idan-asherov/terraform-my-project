variable "environment" {
  description = "Which environment (dev, test, prod)"
  type        = string
  default     = "dev"
}

variable "project_owner" {
  description = "Who is the project owner"
  type        = string
  default     = "idan"
}

variable "app_port" {
  description = "Application port"
  type        = number
  default     = 3000
}
