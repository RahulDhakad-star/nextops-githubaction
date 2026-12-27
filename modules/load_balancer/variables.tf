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

variable "frontend_port" {
  description = "Load Balancer frontend port"
  type        = number
  default     = 80
}

variable "backend_port" {
  description = "Load Balancer backend port"
  type        = number
  default     = 80
}

variable "backend_nic_ids" {
  description = "VM NICs ka map jo LB backend pool me add hongi (for_each ke liye)"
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
