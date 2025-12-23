# terraform {
#   required_providers {
#     azurerm = {
#       source = "hashicorp/azurerm"
#        version = "4.57.0"
#     }
#   }
# }

# provider "azurerm" {

# features{}

# subscription_id = "02e2bf71-710c-4170-b8d6-c0cf2ca7551b"
# }

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
  backend "azurerm" {
    use_oidc             = true                # Can also be set via `ARM_USE_OIDC` environment variable.
    use_azuread_auth     = true                # Can also be set via `ARM_USE_AZUREAD` environment variable.
    resource_group_name = "rg-new"
    storage_account_name = "storageex123"      # There is not environment variable support for this input.
    container_name       = "testcontainer"     # There is not environment variable support for this input.
    key                  = "terraform.tfstate" # There is not environment variable support for this input.
  }
}

provider "azurerm" {
  # Configuration options
  features {}
  subscription_id = "02e2bf71-710c-4170-b8d6-c0cf2ca7551b"
}
