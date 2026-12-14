### Identité ###
variable "project" {
  description = "Nom du projet (préfixe des ressources)"
  type        = string
}

variable "env" {
  description = "Environnement : dev, staging ou prod"
  type        = string
}

### Placement réseau (fourni par le composant network) ###
variable "vpc_id" {
  description = "ID du VPC dans lequel créer le security group"
  type        = string
}

variable "subnet_id" {
  description = "ID du sous-réseau public où placer l'instance"
  type        = string
}

### Instance ###
variable "instance_type" {
  description = "Type de l'instance EC2 (t3.micro, t3.small, t3.medium...)"
  type        = string
}

variable "ami_ssm_parameter" {
  description = "Paramètre SSM qui donne l'AMI Amazon Linux 2023 la plus récente"
  type        = string
  default     = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}