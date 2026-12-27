variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group ka naam"
  type        = string
}

variable "subnet_ids" {
  description = "VNet module se aaye hue subnet IDs ka map"
  type        = map(string)
}

variable "vms" {
  description = "VMs ka map (for_each ke liye - frontend & backend)"
  type = map(object({
    name       = string
    size       = string
    subnet_key = string
    zone       = optional(string)
  }))
}

variable "admin_username" {
  description = "VM admin username"
  type        = string
}

variable "admin_password" {
  description = "VM admin password"
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
