terraform {
  required_version = ">= 1.11.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "account" {
  count    = 4
  filename = "${path.module}/accounts/stlabdev${count.index + 1}.txt"
  content  = "storage account ${count.index + 1}\n"
}
