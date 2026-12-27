variable "resource_group_name" {
  description = "Azure Resource Group ka naam"
  type        = string
}

variable "location" {
  description = "Azure region (e.g., Central India, East US)"
  type        = string
}

variable "vnet_name" {
  description = "Virtual Network ka naam"
  type        = string
}

variable "vnet_address_space" {
  description = "Virtual Network ka address space"
  type        = list(string)
}

variable "subnet_name" {
  description = "Subnet ka naam"
  type        = string
}

variable "subnet_address_prefixes" {
  description = "Subnet ka address prefix"
  type        = list(string)
}

variable "storage_account_prefix" {
  description = "Storage account ka prefix (sirf lowercase letters aur numbers, bina hyphen ke)"
  type        = string
}

variable "account_tier" {
  description = "Storage account tier (Standard ya Premium)"
  type        = string
  default     = "Standard"
}

variable "account_replication_type" {
  description = "Storage replication type (LRS, GRS, RAGRS, ZRS)"
  type        = string
  default     = "LRS"
}
