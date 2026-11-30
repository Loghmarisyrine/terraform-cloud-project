variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "Région de déploiement"
}

variable "project_name" {
  type        = string
  default     = "cloud5"
  description = "Préfixe de nommage"
}

variable "environment" {
  type        = string
  default     = "prod"
  description = "Nom de l'environnement"
  validation {
    condition     = contains(["dev", "test", "prod"], var.environment)
    error_message = "environment doit être dev, test ou prod."
  }
}

variable "owner" {
  type        = string
  description = "Propriétaire des ressources (tag Owner)"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.20.0.0/16"
  description = "Bloc réseau principal"
}
variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Type d'instance"
}

variable "min_size" {
  type        = number
  default     = 2
  description = "Nombre minimal d'instances"
}

variable "max_size" {
  type        = number
  default     = 6
  description = "Nombre maximal d'instances"
}
variable "db_instance_class" {
  type        = string
  default     = "db.t3.micro"
  description = "Classe RDS"
}

variable "db_password" {
  type        = string
  sensitive   = true
  description = "Mot de passe administrateur de la base (fichier secrets.auto.tfvars, jamais dans Git)"
}
variable "storage_bucket_name" {
  type        = string
  default     = "cloud5-prod-assets-syrine2026"
  description = "Nom du bucket S3 applicatif (créé au préalable)"
}
variable "single_nat_gateway" {
  type        = bool
  default     = false
  description = "Une seule NAT Gateway (économie) ou une par zone"
}

variable "db_multi_az" {
  type        = bool
  default     = true
  description = "Base de données Multi-AZ"
}

variable "db_skip_final_snapshot" {
  type        = bool
  default     = false
  description = "Ignorer le snapshot final à la suppression de la base"
}

variable "db_backup_retention_period" {
  type        = number
  default     = 7
  description = "Conservation des sauvegardes en jours"
}
