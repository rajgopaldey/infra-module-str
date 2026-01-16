variable "rgs" {}
variable "pips" {}
variable "azure_cointainer_regetry" {}
variable "mysql_server" {}
variable "mysql_db" {}
variable "azure_kubernetes_cluster" {}

    


module "resource" {
source = "../../Module/azurerm_Resource_Group"
rgs     = var.rgs
}

module "pipmodule" {
    source = "../../Module/Azurerm_Public_Ip"
    depends_on = [module.resource]
  pip = var.pips
}

module "acr" {
  source = "../../Module/azurerm_cointainer_regetry"
  depends_on = [ module.resource ]
  acr_name = var.azure_cointainer_regetry
}

module "server" {
  source = "../../Module/azurerm_sql_server"
  depends_on = [ module.resource ]
  sqlserver = var.mysql_server
  
}

module "sqldb" {
  source = "../../Module/azurerm_sql_database"
  depends_on = [module.server]
  # merge in the server_id from the sql server module so each DB object satisfies the module's
  # expected type (requires server_id). Assumes a single server id used for all DB entries.
  # module.server.sqlserverid is a map (server keys -> id). Take the first server id
  # (assumes a single server) and assign that string to each DB's server_id.
  sqldb = { for k, v in var.mysql_db : k => merge(v, { server_id = element(values(module.server.sqlserverid), 0) }) }
  # Provide a map of server ids keyed the same as the DB map. Here we map every DB entry
  # to the single server id produced by the server module.
  sqlserverids = { for k, v in var.mysql_db : k => element(values(module.server.sqlserverid), 0) }
}


module "aks" {
  source = "../../Module/azurerrm_aKS"
  depends_on = [module.resource]
  cluster = var.azure_kubernetes_cluster
}