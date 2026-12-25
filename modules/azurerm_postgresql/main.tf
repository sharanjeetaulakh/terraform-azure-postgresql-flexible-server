resource "azurerm_postgresql_flexible_server" "postgresql-flexible" {
  for_each                      = var.pgsql
  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  version                       = each.value.version
  public_network_access_enabled = each.value.public_network_access_enabled
  
  administrator_login           = each.value.administrator_login
  administrator_password        = each.value.administrator_password
  zone                          = each.value.zone
  storage_mb                    = each.value.storage_mb
  storage_tier                  = each.value.storage_tier
  sku_name                      = each.value.sku_name
}
resource "azurerm_postgresql_flexible_server_firewall_rule" "client" {
  for_each = var.pgsql

  name      = each.value.name
  server_id = azurerm_postgresql_flexible_server.postgresql-flexible[each.key].id

  start_ip_address = trimspace(data.http.client_ip.response_body)
  end_ip_address   = trimspace(data.http.client_ip.response_body)
}