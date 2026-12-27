output "postgres_fqdn" {
  description = "pgAdmin me Host name ke liye FQDN"
  value       = azurerm_postgresql_flexible_server.postgres.fqdn
}

output "database_name" {
  value = azurerm_postgresql_flexible_server_database.db.name
}

output "postgres_admin_username" {
  value = var.admin_username
}
