output "key_vault_id" {
  value = azurerm_key_vault.kv.id
}

output "key_vault_name" {
  value = azurerm_key_vault.kv.name
}

output "key_vault_uri" {
  value = azurerm_key_vault.kv.vault_uri
}

output "usernames" {
  description = "Key Vault me stored usernames"
  value       = { for k, s in azurerm_key_vault_secret.usernames : k => s.value }
  sensitive   = true
}

output "passwords" {
  description = "Key Vault me stored auto-generated passwords"
  value       = { for k, s in azurerm_key_vault_secret.passwords : k => s.value }
  sensitive   = true
}
