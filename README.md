# Azure Preproduction Infrastructure (Terraform Parent-Child + GitHub Actions)

Modular **Parent-Child** Terraform setup for deploying a secure Azure **Preproduction** environment in **Japan East**, automated via GitHub Actions with an Azure Storage remote state backend.

## Architecture Overview

```text
                         ┌───────────────────────────────────────────────┐
                         │           Azure Standard Load Balancer        │
                         │                  (lb-preprod)                 │
                         ├───────────────────────┬───────────────────────┤
                         │  Public IP 1 (:80)    │  Public IP 2 (:8080)  │
                         └───────────┬───────────┴───────────┬───────────┘
                                     │                       │
                                     ▼                       ▼
┌────────────────────────────────────────────────────────────────────────────┐
│                        VNet: vnet-preprod (10.10.0.0/16)                   │
│                                                                            │
│  ┌────────────────────────┐ ┌────────────────────────┐ ┌────────────────┐  │
│  │  snet-preprod-frontend │ │  snet-preprod-backend  │ │ AzureBastion   │  │
│  │     (10.10.1.0/24)     │ │     (10.10.2.0/24)     │ │ Subnet (/26)   │  │
│  │                        │ │                        │ │                │  │
│  │  vm-preprod-frontend   │ │  vm-preprod-backend    │ │ bastion-preprod│  │
│  │  Standard_D2s_v5 (Z1)  │ │  Standard_D2s_v5 (Z3)  │ │ (SSH Login)    │  │
│  │  Private IP Only       │ │  Private IP Only       │ └────────────────┘  │
│  └────────────────────────┘ └────────────────────────┘                     │
└────────────────────────────────────────────────────────────────────────────┘
                                     │
         ┌───────────────────────────┴───────────────────────────┐
         ▼                                                       ▼
┌────────────────────────────┐                       ┌────────────────────────┐
│   Azure Key Vault          │                       │ PostgreSQL Flexible    │
│   (kv-preprod-xxxxx)       │                       │ Server (v16)           │
│ - vm-admin-username/pass   │                       │ - DB: preprod_db       │
│ - postgres-admin-user/pass │                       │ - pgAdmin Firewall     │
└────────────────────────────┘                       └────────────────────────┘
```

## Repository Structure

```text
GitHub-test-pipeline/
├── .github/
│   └── workflows/
│       └── terraform.yml          # CI/CD pipeline (init, fmt, plan, apply)
├── env/
│   └── preproduction/             # Parent module (Preproduction environment)
│       ├── provider.tf            # azurerm/random providers & remote backend
│       ├── main.tf                # Calls all child modules
│       ├── variables.tf           # Environment input variable definitions
│       ├── terraform.tfvars       # Preproduction values (Japan East, D-series)
│       └── outputs.tf             # LB IPs, VM Private IPs, KV, Bastion, Postgres FQDN
└── modules/                       # Reusable Child modules (for_each driven)
    ├── resource_group/            # Azure Resource Group
    ├── key_vault/                 # Azure Key Vault + auto-generated random passwords
    ├── vnet/                      # VNet, Subnets (for_each) & App NSG (80, 8080, SSH)
    ├── linux_vm/                  # Frontend & Backend Ubuntu VMs (no Public IP)
    ├── load_balancer/             # Standard LB with separate Public IPs & pools per VM
    ├── bastion/                   # Azure Bastion Host for private VM SSH access
    └── postgresql/                # PostgreSQL Flexible Server, DB & pgAdmin firewall
```

## Child Modules Summary

| Module | Key Resources | Highlights |
| :--- | :--- | :--- |
| `modules/resource_group` | `azurerm_resource_group` | Base RG with common tags |
| `modules/key_vault` | `azurerm_key_vault`, `random_password`, `azurerm_key_vault_secret` | Zero hardcoded passwords; stores VM & PostgreSQL credentials securely |
| `modules/vnet` | `azurerm_virtual_network`, `azurerm_subnet`, `azurerm_network_security_group` | Creates `frontend`, `backend`, and `AzureBastionSubnet` via `for_each` |
| `modules/linux_vm` | `azurerm_network_interface`, `azurerm_linux_virtual_machine` | Ubuntu 22.04 LTS (`Standard_D2s_v5`, Zones 1 & 3), Private IP only |
| `modules/load_balancer` | `azurerm_lb`, `azurerm_public_ip`, `azurerm_lb_backend_address_pool`, `azurerm_lb_rule` | Dedicated Public IP & Backend Pool for Frontend (`:80`) and Backend (`:8080`) |
| `modules/bastion` | `azurerm_bastion_host`, `azurerm_public_ip` | Secure browser-based SSH access into private VMs |
| `modules/postgresql` | `azurerm_postgresql_flexible_server`, `azurerm_postgresql_flexible_server_database`, `azurerm_postgresql_flexible_server_firewall_rule` | PostgreSQL 16 with firewall rules for pgAdmin access |

## Remote State Backend

Terraform state is stored remotely in Azure Storage (configured in `env/preproduction/provider.tf`):

- **Resource Group**: `B18_G2_RG`
- **Storage Account**: `b18g2groupstoragedec`
- **Container**: `test`
- **State File Key**: `preproduction.terraform.tfstate`

## GitHub Actions CI/CD

The workflow `.github/workflows/terraform.yml` runs from `working-directory: env/preproduction`:

- **On Pull Request**: `terraform init` → `terraform fmt -check` → `terraform plan`
- **On Push to `main`**: `terraform init` → `terraform fmt -check` → `terraform plan` → `terraform apply -auto-approve`

### Required GitHub Secrets

Add these secrets under **Repository Settings → Secrets and variables → Actions** (or the `production` environment):

| Secret Name | Description |
| :--- | :--- |
| `ARM_CLIENT_ID` | Azure Service Principal Application (client) ID |
| `ARM_CLIENT_SECRET` | Azure Service Principal Client Secret value |
| `ARM_SUBSCRIPTION_ID` | Target Azure Subscription ID |
| `ARM_TENANT_ID` | Microsoft Entra Directory (tenant) ID |

## Local Usage

```bash
cd env/preproduction
terraform init
terraform fmt -check -recursive ../..
terraform plan
terraform apply
```

## Accessing Deployed Resources

### 1. Fetch Credentials from Azure Key Vault
```bash
az keyvault secret show --vault-name <key_vault_name> --name vm-admin-password --query value -o tsv
az keyvault secret show --vault-name <key_vault_name> --name postgres-admin-password --query value -o tsv
```

### 2. SSH into Private VMs via Azure Bastion
1. Open **Azure Portal** → select `vm-preprod-frontend` or `vm-preprod-backend`.
2. Go to **Connect → Bastion**.
3. Sign in with `azureuser` and the `vm-admin-password` secret from Key Vault.

### 3. Connect to PostgreSQL via pgAdmin
- **Host**: `<postgres_fqdn>` (from Terraform outputs)
- **Port**: `5432`
- **Maintenance DB**: `preprod_db`
- **Username**: `pgadminuser`
- **Password**: `postgres-admin-password` secret from Key Vault
- **SSL Mode**: `Require`
