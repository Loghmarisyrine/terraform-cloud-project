variable "name_prefix" {
  type        = string
  description = "Préfixe de nommage <projet>-<environnement>"
}

variable "vpc_id" {
  type        = string
  description = "ID du VPC"
}

variable "app_port" {
  type        = number
  default     = 80
  description = "Port HTTP des instances applicatives"
}

variable "db_port" {
  type        = number
  default     = 3306
  description = "Port de la base de données (3306 MySQL, 5432 PostgreSQL)"
}

variable "admin_cidr" {
  type        = string
  default     = null
  description = "CIDR autorisé pour l'administration (null = aucun accès admin)"
}

variable "instance_profile_name" {
  type        = string
  default     = "LabInstanceProfile"
  description = "Profil IAM existant à attacher aux instances (Learner Lab)"
}
