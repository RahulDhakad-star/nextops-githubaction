variable "key_vault_name_prefix" {
  description = "Key Vault name ka prefix (random suffix auto add hoga, total <= 24 chars)"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group ka naam"
  type        = string
}

variable "sku_name" {
  description = "Key Vault SKU (standard ya premium)"
  type        = string
  default     = "standard"
}

variable "username_secrets" {
  description = "Key Vault me store hone wale usernames ka map (for_each)"
  type        = map(string)
}

variable "password_secret_names" {
  description = "Jin secret names ke liye random strong password generate karke Key Vault me save karna hai"
  type        = list(string)
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
