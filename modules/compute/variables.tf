variable "name_prefix" {
  type        = string
  description = "Préfixe de nommage <projet>-<environnement>"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Sous-réseaux privés applicatifs"
}

variable "app_sg_id" {
  type        = string
  description = "Security Group applicatif"
}

variable "instance_profile_name" {
  type        = string
  description = "Profil IAM attaché aux instances"
}

variable "target_group_arn" {
  type        = string
  description = "ARN du Target Group de l'ALB"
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
  validation {
    condition     = var.min_size >= 2
    error_message = "min_size doit être au moins 2 (haute disponibilité)."
  }
}

variable "max_size" {
  type        = number
  default     = 4
  description = "Nombre maximal d'instances"
}

variable "desired_capacity" {
  type        = number
  default     = 2
  description = "Nombre d'instances souhaité au démarrage"
}
