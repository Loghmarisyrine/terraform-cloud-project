variable "name_prefix" {
  type        = string
  description = "Préfixe de nommage <projet>-<environnement>"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR du VPC"
  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr doit être un CIDR valide."
  }
}

variable "azs" {
  type        = list(string)
  description = "Zones de disponibilité (au moins 2)"
  validation {
    condition     = length(var.azs) >= 2
    error_message = "Au moins deux zones de disponibilité sont requises."
  }
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR des sous-réseaux publics"
}

variable "private_app_subnet_cidrs" {
  type        = list(string)
  description = "CIDR des sous-réseaux privés applicatifs"
}

variable "private_db_subnet_cidrs" {
  type        = list(string)
  description = "CIDR des sous-réseaux privés base de données"
}

variable "single_nat_gateway" {
  type        = bool
  default     = true
  description = "Une seule NAT Gateway pour réduire les coûts"
}
