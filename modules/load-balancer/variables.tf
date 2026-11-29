variable "name_prefix" {
  type        = string
  description = "Préfixe de nommage <projet>-<environnement>"
}

variable "vpc_id" {
  type        = string
  description = "ID du VPC"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Sous-réseaux publics du Load Balancer"
}

variable "alb_sg_id" {
  type        = string
  description = "Security Group du Load Balancer"
}

variable "app_port" {
  type        = number
  default     = 80
  description = "Port des instances applicatives"
}

variable "health_check_path" {
  type        = string
  default     = "/"
  description = "Chemin du health check"
}
