terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0.0"
    }
  }
}

resource "azurerm_resource_group" "dr" {
  name     = "${var.project_name}-${var.environment}-dr-rg"
  location = var.location

  tags = merge(var.common_tags, {
    Role = "DR"
  })
}

resource "azurerm_virtual_network" "dr" {
  name                = "${var.project_name}-${var.environment}-dr-vnet"
  address_space       = [var.vnet_cidr]
  location            = azurerm_resource_group.dr.location
  resource_group_name = azurerm_resource_group.dr.name

  tags = merge(var.common_tags, {
    Role = "DR"
  })
}

resource "azurerm_subnet" "private" {
  name                 = "private-subnet"
  resource_group_name  = azurerm_resource_group.dr.name
  virtual_network_name = azurerm_virtual_network.dr.name
  address_prefixes     = [cidrsubnet(var.vnet_cidr, 8, 10)]

  service_endpoints = ["Microsoft.Sql", "Microsoft.Storage"]
}

resource "azurerm_subnet" "public" {
  name                 = "public-subnet"
  resource_group_name  = azurerm_resource_group.dr.name
  virtual_network_name = azurerm_virtual_network.dr.name
  address_prefixes     = [cidrsubnet(var.vnet_cidr, 8, 1)]
}

resource "azurerm_mssql_server" "dr" {
  name                         = "${var.project_name}-${var.environment}-dr-sql"
  resource_group_name          = azurerm_resource_group.dr.name
  location                     = azurerm_resource_group.dr.location
  version                      = "12.0"
  administrator_login          = var.db_username
  administrator_login_password = var.db_password

  tags = merge(var.common_tags, {
    Role = "DR"
  })
}

resource "azurerm_mssql_database" "dr" {
  name           = var.db_name
  server_id      = azurerm_mssql_server.dr.id
  collation      = "SQL_Latin1_General_CP1_CI_AS"
  max_size_gb    = 100
  sku_name       = var.db_sku
  zone_redundant = true

  geo_backup_enabled = true

  tags = merge(var.common_tags, {
    Role = "DR"
  })
}

resource "azurerm_mssql_virtual_network_rule" "dr" {
  name      = "allow-private-subnet"
  server_id = azurerm_mssql_server.dr.id
  subnet_id = azurerm_subnet.private.id
}

resource "azurerm_storage_account" "dr" {
  name                     = replace("${var.project_name}${var.environment}dr", "-", "")
  resource_group_name      = azurerm_resource_group.dr.name
  location                 = azurerm_resource_group.dr.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
  min_tls_version          = "TLS1_2"

  blob_properties {
    versioning_enabled = true

    delete_retention_policy {
      days = 35
    }

    container_delete_retention_policy {
      days = 35
    }
  }

  tags = merge(var.common_tags, {
    Role = "DR"
  })
}

resource "azurerm_storage_container" "dr" {
  name                  = "dr-data"
  storage_account_name  = azurerm_storage_account.dr.name
  container_access_type = "private"
}

resource "azurerm_recovery_services_vault" "dr" {
  name                = "${var.project_name}-${var.environment}-dr-vault"
  location            = azurerm_resource_group.dr.location
  resource_group_name = azurerm_resource_group.dr.name
  sku                 = "Standard"

  soft_delete_enabled = true

  tags = merge(var.common_tags, {
    Role = "DR"
  })
}

resource "azurerm_backup_policy_vm" "dr" {
  name                = "${var.project_name}-${var.environment}-dr-policy"
  resource_group_name = azurerm_resource_group.dr.name
  recovery_vault_name = azurerm_recovery_services_vault.dr.name

  backup {
    frequency = "Daily"
    time      = "03:00"
  }

  retention_daily {
    count = 7
  }

  retention_weekly {
    count    = 4
    weekdays = ["Sunday"]
  }

  retention_monthly {
    count    = 12
    weekdays = ["Sunday"]
    weeks    = ["First"]
  }
}
