terraform {
  required_version = ">= 1.11.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "random_pet" "name" {
  prefix = "lab"
  length = 2
}

resource "local_file" "name" {
  filename = "${path.module}/out/name.txt"
  content  = "${random_pet.name.id}\n"
}

provider "local" {
  alias = "second"
}

resource "local_file" "copy" {
  provider = local.second
  filename = "${path.module}/out/copy.txt"
  content  = "${random_pet.name.id}\n"
}
