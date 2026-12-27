output "key_vault_name" {
  description = "Azure Key Vault jahan VM aur PostgreSQL ke ID/Password stored hain"
  value       = module.key_vault.key_vault_name
}

output "key_vault_uri" {
  value = module.key_vault.key_vault_uri
}

output "load_balancer_public_ips" {
  description = "Frontend aur Backend ke alag-alag Load Balancer Public IPs"
  value       = module.load_balancer.lb_public_ips
}

output "vm_private_ips" {
  description = "Frontend aur Backend VMs ke Private IPs (No Public IP)"
  value       = module.vms.vm_private_ips
}

output "bastion_dns_name" {
  description = "Azure Bastion host ka DNS"
  value       = module.bastion.bastion_dns_name
}

output "postgres_fqdn" {
  description = "pgAdmin me Host name field me ye dalna hai"
  value       = module.postgresql.postgres_fqdn
}

output "postgres_database_name" {
  value = module.postgresql.database_name
}
