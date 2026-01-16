rgs = {
  rg1 = {
    name     = "AvishekRg"
    location = "CentralIndia"
    tags = {
      ManagedBy   = "Terraform"
      Owner       = "TodoAppTeam"
      Environment = "dev"
    }
  }
}

pips = {
  pip1 = {
    name                = "Avishekpip"
    resource_group_name = "AvishekRg"
    location            = "CentralIndia"
    tags = {
      ManagedBy   = "Terraform"
      Owner       = "TodoAppTeam"
      Environment = "dev"
    }
  }
}

azure_cointainer_regetry = {
  acr1 = {
    name                = "avishekacr"
    resource_group_name = "AvishekRg"
    location            = "CentralIndia"
    tags = {
      ManagedBy   = "Terraform"
      Owner       = "TodoAppTeam"
      Environment = "dev"
    }
  }
}

mysql_server = {
  server1 = {
    name                         = "avisheksqlserver" # server name a kono upper case ba "_" use hobe na only lower case or "-" can use
    resource_group_name          = "AvishekRg"
    location                     = "CentralIndia"
    administrator_login          = "Avishek123"
    administrator_login_password = "Avishek@123"
    tags = {
      ManagedBy   = "Terraform"
      Owner       = "TodoAppTeam"
      Environment = "dev"
    }
  }
}

mysql_db = {
  db1 = {
    name = "avisheksqldb"
    tags = {
      ManagedBy   = "Terraform"
      Owner       = "TodoAppTeam"
      Environment = "dev"
    }
  }
}

azure_kubernetes_cluster = {
  cluster1 = {
    name                = "avishekaks"
    location            = "CentralIndia"
    resource_group_name = "AvishekRg"
    dns_prefix          = "avishekaks"
    node_count = 1
    vm_size = "Standard_B2s"
    tags = {
      ManagedBy   = "Terraform"
      Owner       = "TodoAppTeam"
      Environment = "dev"
    }
  }
}
