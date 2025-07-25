terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.37.0"
    }
  }
}

provider "azurerm" {
  # Configuration options
  features {}
  subscription_id = "ba3dd1c9-2ade-4648-a13f-65581e2a2874"
}
resource "azurerm_resource_group" "rg" {
  name     = "chandan-resources"
  location = "West Europe"
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "chandan-aks1"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "exampleaks1"

  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    = "Standard_DC2ads_v5"
  }

  identity {
    type = "SystemAssigned"
  }

#   tags = {
#     Environment = "Production"
#   }
}

# output "client_certificate" {
#   value     = azurerm_kubernetes_cluster.example.kube_config[0].client_certificate
#   sensitive = true
# }

# output "kube_config" {
#   value = azurerm_kubernetes_cluster.example.kube_config_raw

#   sensitive = true
# }