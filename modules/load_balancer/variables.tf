variable "lb_name" {
  description = "Load Balancer ka naam"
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

variable "lb_pools" {
  description = "Alag-alag backend pools + unke dedicated Public IP aur ports (for_each)"
  type = map(object({
    vm_key        = string
    frontend_port = number
    backend_port  = number
  }))
}

variable "backend_nic_ids" {
  description = "VM module se aaye hue NIC details ka map"
  type = map(object({
    nic_id                = string
    ip_configuration_name = string
  }))
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
