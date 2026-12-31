
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "portfolio" {
  name     = "rg-azure-portfolio-dev"
  location = "swedencentral"

  tags = {
    Environment = "Development"
    Project     = "Azure-Administrator-Portfolio"
    ManagedBy   = "Terraform"
  }
}

output "resource_group_name" {
  value = azurerm_resource_group.portfolio.name
}

output "resource_group_location" {
  value = azurerm_resource_group.portfolio.location
}
