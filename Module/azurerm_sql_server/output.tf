output "sqlserverid" {
  value = { for k, v in azurerm_mssql_server.example : k => v.id }
  description = "output for mysql server which will be used in sql db"
  
}