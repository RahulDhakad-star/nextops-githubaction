resource_group_name = "rg-preprod-app"
location            = "Japan East"

tags = {
  environment = "preproduction"
  managed_by  = "terraform"
}

key_vault_name_prefix = "kv-preprod"

key_vault_usernames = {
  "vm-admin-username"       = "azureuser"
  "postgres-admin-username" = "pgadminuser"
}

key_vault_password_secrets = [
  "vm-admin-password",
  "postgres-admin-password"
]

vnet_name          = "vnet-preprod"
vnet_address_space = ["10.10.0.0/16"]

subnets = {
  frontend = {
    name             = "snet-preprod-frontend"
    address_prefixes = ["10.10.1.0/24"]
  }
  backend = {
    name             = "snet-preprod-backend"
    address_prefixes = ["10.10.2.0/24"]
  }
  bastion = {
    name             = "AzureBastionSubnet" # Azure Bastion ke liye exact yahi naam zaroori hai
    address_prefixes = ["10.10.3.0/26"]
  }
}

vms = {
  frontend = {
    name       = "vm-preprod-frontend"
    size       = "Standard_D2s_v5"
    subnet_key = "frontend"
    zone       = "1"
  }
  backend = {
    name       = "vm-preprod-backend"
    size       = "Standard_D2s_v5"
    subnet_key = "backend"
    zone       = "3"
  }
}

lb_name = "lb-preprod"

lb_pools = {
  frontend = {
    vm_key        = "frontend"
    frontend_port = 80
    backend_port  = 80
  }
  backend = {
    vm_key        = "backend"
    frontend_port = 8080
    backend_port  = 8080
  }
}

bastion_name = "bastion-preprod"

postgres_server_prefix = "pg-preprod-db"
postgres_version       = "16"
postgres_sku_name      = "B_Standard_B1ms"
postgres_database_name = "preprod_db"

# pgAdmin se connect karne ke liye: testing ke liye 0.0.0.0-255.255.255.255 diya hai,
# security ke liye isko apne public IP (e.g., "x.x.x.x" to "x.x.x.x") se replace karein
postgres_firewall_rules = {
  allow-pgadmin = {
    start_ip = "0.0.0.0"
    end_ip   = "255.255.255.255"
  }
}
