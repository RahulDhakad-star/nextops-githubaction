output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "subnet_ids" {
  description = "Map of subnet key => subnet ID"
  value       = { for k, s in azurerm_subnet.subnets : k => s.id }
}
