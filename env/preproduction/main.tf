module "resource_group" {
  source = "../../modules/resource_group"

  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = var.tags
}

module "key_vault" {
  source = "../../modules/key_vault"

  key_vault_name_prefix = var.key_vault_name_prefix
  location              = module.resource_group.location
  resource_group_name   = module.resource_group.name
  username_secrets      = var.key_vault_usernames
  password_secret_names = var.key_vault_password_secrets
  tags                  = var.tags
}

module "vnet" {
  source = "../../modules/vnet"

  vnet_name           = var.vnet_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  vnet_address_space  = var.vnet_address_space
  subnets             = var.subnets
  tags                = var.tags
}

module "vms" {
  source = "../../modules/linux_vm"

  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  subnet_ids          = module.vnet.subnet_ids
  vms                 = var.vms
  admin_username      = module.key_vault.usernames["vm-admin-username"]
  admin_password      = module.key_vault.passwords["vm-admin-password"]
  tags                = var.tags
}

module "load_balancer" {
  source = "../../modules/load_balancer"

  lb_name             = var.lb_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  frontend_port       = var.lb_frontend_port
  backend_port        = var.lb_backend_port
  backend_nic_ids     = module.vms.nic_info
  tags                = var.tags
}

module "bastion" {
  source = "../../modules/bastion"

  bastion_name        = var.bastion_name
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  bastion_subnet_id   = module.vnet.subnet_ids["bastion"]
  tags                = var.tags
}

module "postgresql" {
  source = "../../modules/postgresql"

  server_name_prefix  = var.postgres_server_prefix
  location            = module.resource_group.location
  resource_group_name = module.resource_group.name
  postgres_version    = var.postgres_version
  sku_name            = var.postgres_sku_name
  admin_username      = module.key_vault.usernames["postgres-admin-username"]
  admin_password      = module.key_vault.passwords["postgres-admin-password"]
  database_name       = var.postgres_database_name
  firewall_rules      = var.postgres_firewall_rules
  tags                = var.tags
}
