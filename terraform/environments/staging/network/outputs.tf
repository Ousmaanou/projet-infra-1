output "vpc_id" {
  description = "ID du VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
  description = "Plage d'adresses du VPC"
  value       = module.vpc.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "ID des sous-réseaux publics (1a puis 1b)"
  value       = module.vpc.public_subnets
}

output "private_subnet_ids" {
  description = "ID des sous-réseaux privés (1a puis 1b)"
  value       = module.vpc.private_subnets
}

output "nat_public_ips" {
  description = "IP publique(s) du ou des NAT Gateway"
  value       = module.vpc.nat_public_ips
}