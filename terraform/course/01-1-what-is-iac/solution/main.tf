terraform {
  required_version = ">= 1.11.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "readme" {
  filename = "${path.module}/env/README.txt"
  content  = "Test environment, built from code.\n"
}

resource "local_file" "network" {
  filename = "${path.module}/env/network.txt"
  content  = "address_space = 10.0.0.0/16\n"
}

resource "local_file" "firewall" {
  filename = "${path.module}/env/firewall.txt"
  content  = "allow 203.0.113.0/24\n"
}

resource "local_file" "storage" {
  filename = "${path.module}/env/storage.txt"
  content  = "sku = Standard_LRS\n"
}
