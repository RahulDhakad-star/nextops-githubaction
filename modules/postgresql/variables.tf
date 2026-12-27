variable "server_name_prefix" {
  description = "PostgreSQL server name ka prefix (random suffix auto add hoga)"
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

variable "postgres_version" {
  description = "PostgreSQL version"
  type        = string
  default     = "16"
}

variable "sku_name" {
  description = "PostgreSQL Flexible Server SKU"
  type        = string
  default     = "B_Standard_B1ms"
}

variable "storage_mb" {
  description = "Storage size in MB"
  type        = number
  default     = 32768
}

variable "admin_username" {
  description = "PostgreSQL admin username (pgAdmin login ke liye)"
  type        = string
}

variable "admin_password" {
  description = "PostgreSQL admin password (pgAdmin login ke liye)"
  type        = string
  sensitive   = true
}

variable "database_name" {
  description = "Default database ka naam"
  type        = string
}

variable "firewall_rules" {
  description = "pgAdmin aur Azure services ke liye firewall rules (for_each)"
  type = map(object({
    start_ip = string
    end_ip   = string
  }))
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
