terraform {
  required_version = ">= 1.11.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7.0"
    }
  }
}

resource "random_pet" "name" {
  prefix = "lab"
  length = 2
}

output "name" {
  value = random_pet.name.id
}
