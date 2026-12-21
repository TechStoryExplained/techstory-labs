terraform {
  required_version = ">= 1.11.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
  }
}

resource "random_pet" "name" {
  prefix = "techstory"
  length = 3
}

output "name" {
  value = random_pet.name.id
}
