output "instance_id" {
  description = "ID de l'instance EC2"
  value       = module.application.instance_id
}

output "public_dns" {
  description = "Nom DNS public de l'instance"
  value       = module.application.public_dns
}

output "website_url" {
  description = "URL du site Nginx"
  value       = module.application.website_url
}

output "security_group_id" {
  description = "ID du security group"
  value       = module.application.security_group_id
}
