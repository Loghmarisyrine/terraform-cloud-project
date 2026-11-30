variable "bucket_name" {
  type        = string
  description = "Nom du bucket S3 existant à configurer"
}

variable "logs_expiration_days" {
  type        = number
  default     = 90
  description = "Durée de conservation des objets du préfixe logs/ en jours"
  validation {
    condition     = var.logs_expiration_days >= 1
    error_message = "logs_expiration_days doit être supérieur ou égal à 1."
  }
}

variable "noncurrent_version_days" {
  type        = number
  default     = 30
  description = "Durée de conservation des anciennes versions en jours"
}
