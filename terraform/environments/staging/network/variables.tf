### Général ###
variable "project" {
  description = "Nom du projet (préfixe de toutes les ressources)"
  type        = string
}

variable "env" {
  description = "Environnement : dev, staging ou prod"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.env)
    error_message = "env doit valoir dev, staging ou prod."
  }
}

variable "region" {
  description = "Région AWS"
  type        = string
}

### Réseau ###
variable "vpc_cidr" {
  description = "Plage d'adresses du VPC"
  type        = string
}

variable "azs" {
  description = "Les 2 zones de disponibilité"
  type        = list(string)
}

variable "public_subnets" {
  description = "Sous-réseaux publics (1 par zone)"
  type        = list(string)
}

variable "private_subnets" {
  description = "Sous-réseaux privés (1 par zone)"
  type        = list(string)
}

variable "single_nat_gateway" {
  description = "true = 1 seul NAT partagé (dev, staging) ; false = 1 NAT par zone (prod)"
  type        = bool
}