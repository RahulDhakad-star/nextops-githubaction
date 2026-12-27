data "azurerm_client_config" "current" {}

resource "random_string" "kv_suffix" {
  length  = 5
  upper   = false
  special = false
}

resource "azurerm_key_vault" "kv" {
  name                        = "${var.key_vault_name_prefix}-${random_string.kv_suffix.result}"
  location                    = var.location
  resource_group_name         = var.resource_group_name
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  sku_name                    = var.sku_name
  rbac_authorization_enabled  = false
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false
  enabled_for_disk_encryption = true
  tags                        = var.tags

  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    secret_permissions = [
      "Get",
      "List",
      "Set",
      "Delete",
      "Recover",
      "Backup",
      "Restore",
      "Purge"
    ]
  }
}

# Passwords auto-generate honge (koi hardcoded password nahi)
resource "random_password" "generated" {
  for_each = toset(var.password_secret_names)

  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+?"
}

resource "azurerm_key_vault_secret" "passwords" {
  for_each = toset(var.password_secret_names)

  name         = each.key
  value        = random_password.generated[each.key].result
  key_vault_id = azurerm_key_vault.kv.id
}

resource "azurerm_key_vault_secret" "usernames" {
  for_each = var.username_secrets

  name         = each.key
  value        = each.value
  key_vault_id = azurerm_key_vault.kv.id
}
