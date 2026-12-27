resource "azurerm_public_ip" "lb_pip" {
  for_each = var.lb_pools

  name                = "${var.lb_name}-${each.key}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_lb" "lb" {
  name                = var.lb_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
  tags                = var.tags

  dynamic "frontend_ip_configuration" {
    for_each = var.lb_pools
    content {
      name                 = "${frontend_ip_configuration.key}-ip-config"
      public_ip_address_id = azurerm_public_ip.lb_pip[frontend_ip_configuration.key].id
    }
  }
}

resource "azurerm_lb_backend_address_pool" "bepool" {
  for_each = var.lb_pools

  loadbalancer_id = azurerm_lb.lb.id
  name            = "${var.lb_name}-${each.key}-pool"
}

resource "azurerm_lb_probe" "probe" {
  for_each = var.lb_pools

  loadbalancer_id = azurerm_lb.lb.id
  name            = "${each.key}-health-probe"
  protocol        = "Tcp"
  port            = each.value.backend_port
}

resource "azurerm_lb_rule" "rule" {
  for_each = var.lb_pools

  loadbalancer_id                = azurerm_lb.lb.id
  name                           = "${each.key}-lb-rule"
  protocol                       = "Tcp"
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  frontend_ip_configuration_name = "${each.key}-ip-config"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.bepool[each.key].id]
  probe_id                       = azurerm_lb_probe.probe[each.key].id
}

resource "azurerm_network_interface_backend_address_pool_association" "nic_assoc" {
  for_each = var.lb_pools

  network_interface_id    = var.backend_nic_ids[each.value.vm_key].nic_id
  ip_configuration_name   = var.backend_nic_ids[each.value.vm_key].ip_configuration_name
  backend_address_pool_id = azurerm_lb_backend_address_pool.bepool[each.key].id
}
