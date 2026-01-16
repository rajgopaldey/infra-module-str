resource "azurerm_mssql_database" "example" {
  for_each = var.sqldb
  name         = each.value.name
  server_id    = var.sqlserverids[each.key]
  collation    = "SQL_Latin1_General_CP1_CI_AS"
  license_type = "LicenseIncluded"
  max_size_gb  = 2
  sku_name     = "S0"
  enclave_type = "VBS"

  tags = each.value.tags
  }
