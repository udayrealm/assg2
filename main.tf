terraform {
	required_providers {
		azurerm = {
			source  = "hashicorp/azurerm"
			version = ">= 3.0.0"
		}
	}

	required_version = ">= 1.0.0"
}

provider "azurerm" {
	# Assumption: the provided UUID is a subscription ID. If this should be a tenant_id or client_id instead,
	# replace the attribute name accordingly.
	subscription_id = "76e8ab5f-ec0a-44d9-b194-935cd3d63687"

	features {}
}

resource "azurerm_resource_group" "example" {
	name     = "rg-example-terraform"
	location = "eastus"
}

