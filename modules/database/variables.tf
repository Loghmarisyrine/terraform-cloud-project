variable "name_prefix" {
  type        = string
  description = "Préfixe de nommage <projet>-<environnement>"
}

variable "private_db_subnet_ids" {
  type        = list(string)
  description = "Sous-réseaux privés dédiés à la base de données"
  validation {
    condition     = length(var.private_db_subnet_ids) >= 2
    error_message = "RDS exige au moins deux sous-réseaux dans deux zones."
  }
}

variable "db_sg_id" {
  type        = string
  description = "Security Group de la base de données"
}

variable "engine" {
  type        = string
  default     = "mysql"
  description = "Moteur de base de données"
}

variable "engine_version" {
  type        = string
  default     = "8.0"
  description = "Version du moteur"
}

variable "instance_class" {
  type        = string
  default     = "db.t3.micro"
  description = "Classe de l'instance RDS"
}

variable "allocated_storage" {
  type        = number
  default     = 20
  description = "Stockage alloué en Go"
}

variable "db_name" {
  type        = string
  default     = "appdb"
  description = "Nom de la base créée au démarrage"
}

variable "db_username" {
  type        = string
  default     = "dbadmin"
  description = "Utilisateur administrateur de la base"
}

variable "db_password" {
  type        = string
  sensitive   = true
  description = "Mot de passe administrateur (fourni hors dépôt Git)"
  validation {
    condition     = length(var.db_password) >= 12
    error_message = "Le mot de passe doit contenir au moins 12 caractères."
  }
}

variable "multi_az" {
  type        = bool
  default     = false
  description = "Déploiement Multi-AZ (true en prod)"
}

variable "backup_retention_period" {
  type        = number
  default     = 1
  description = "Durée de conservation des sauvegardes en jours"
}

variable "skip_final_snapshot" {
  type        = bool
  default     = true
  description = "Ignorer le snapshot final à la suppression (true en dev et test)"
}