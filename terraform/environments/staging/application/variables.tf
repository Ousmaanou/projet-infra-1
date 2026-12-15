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

### State ###
variable "state_bucket" {
  description = "Bucket S3 qui contient le state du composant network"
  type        = string
}

### Instance ###
variable "instance_type" {
  description = "Type de l'instance EC2"
  type        = string
}
