resource "azurerm_postgresql_flexible_server_firewall_rule" "client" {
  for_each = var.pgsql

  name      = each.value.name
  server_id = azurerm_postgresql_flexible_server.postgresql-flexible[each.key].id

  start_ip_address = trimspace(data.http.client_ip.response_body)
  end_ip_address   = trimspace(data.http.client_ip.response_body)
}