variable "bastion_name" {
  description = "Azure Bastion host ka naam"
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

variable "bastion_subnet_id" {
  description = "AzureBastionSubnet ka ID"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
