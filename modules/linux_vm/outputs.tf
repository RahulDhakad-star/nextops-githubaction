output "vm_private_ips" {
  description = "Har VM ka private IP address"
  value       = { for k, nic in azurerm_network_interface.nic : k => nic.private_ip_address }
}

output "nic_info" {
  description = "Load Balancer backend pool association ke liye NIC details"
  value = {
    for k, nic in azurerm_network_interface.nic : k => {
      nic_id                = nic.id
      ip_configuration_name = "internal"
    }
  }
}
