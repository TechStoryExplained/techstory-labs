# Companion file for "What Is Terraform?" (Tech Story).
# This is the starting point of the video: no tags yet.
# The video shows only the provider and resource blocks; this full file also pins
# the provider version so it behaves the same later.
# Follow README.md step by step. In step 8 you add the tags block shown there.

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "demo" {
  name     = "rg-demo"
  location = "swedencentral"
}
