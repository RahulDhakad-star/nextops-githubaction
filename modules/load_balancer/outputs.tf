output "lb_public_ips" {
  description = "Frontend aur Backend pool ke alag-alag Load Balancer Public IPs"
  value       = { for k, pip in azurerm_public_ip.lb_pip : k => pip.ip_address }
}

output "backend_pool_ids" {
  value = { for k, pool in azurerm_lb_backend_address_pool.bepool : k => pool.id }
}
