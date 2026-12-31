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
    lenght = 2
}

resource "local_file" "hello" {
  filename = "${path.module}/out/hello.txt"
  content = "Hello from ${random_pet.name.id}\n"
}

output "name" {
    value = random_pet.name.id
}
