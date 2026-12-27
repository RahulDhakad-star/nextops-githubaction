variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "key_vault_name_prefix" {
  type = string
}

variable "key_vault_usernames" {
  type = map(string)
}

variable "key_vault_password_secrets" {
  type = list(string)
}

variable "vnet_name" {
  type = string
}

variable "vnet_address_space" {
  type = list(string)
}

variable "subnets" {
  type = map(object({
    name             = string
    address_prefixes = list(string)
  }))
}

variable "vms" {
  type = map(object({
    name       = string
    size       = string
    subnet_key = string
    zone       = optional(string)
  }))
}

variable "lb_name" {
  type = string
}

variable "lb_pools" {
  type = map(object({
    vm_key        = string
    frontend_port = number
    backend_port  = number
  }))
}

variable "bastion_name" {
  type = string
}

variable "postgres_server_prefix" {
  type = string
}

variable "postgres_version" {
  type    = string
  default = "16"
}

variable "postgres_sku_name" {
  type    = string
  default = "B_Standard_B1ms"
}

variable "postgres_database_name" {
  type = string
}

variable "postgres_firewall_rules" {
  type = map(object({
    start_ip = string
    end_ip   = string
  }))
}
