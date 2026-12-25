# PostgreSQL Flexible Server

resource "azurerm_postgresql_flexible_server" "postgresql-flexible" {
  for_each = var.pgsql

  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  version                       = each.value.version
  public_network_access_enabled = true

  administrator_login    = each.value.administrator_login
  administrator_password = each.value.administrator_password

  zone         = each.value.zone
  storage_mb   = each.value.storage_mb
  storage_tier = each.value.storage_tier
  sku_name     = each.value.sku_name
}

# PostgreSQL Firewall Rule - Allow Azure Services

resource "azurerm_postgresql_flexible_server_firewall_rule" "allow_azure_services" {
  for_each = var.pgsql

  name             = each.value.firewall_rule_name
  server_id        = azurerm_postgresql_flexible_server.postgresql-flexible[each.key].id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}
# PostgreSQL Server Configuration

resource "azurerm_postgresql_flexible_server_configuration" "extensions" {
  for_each = var.pgsql

  name      = each.value.extension_configuration_name
  server_id = azurerm_postgresql_flexible_server.postgresql-flexible[each.key].id
  value     = each.value.extensions
}