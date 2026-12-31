terraform {
  required_version = ">= 1.11.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.7"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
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

resource "local_file" "hello" {
  filename = "${path.module}/out/hello.txt"
  content  = "Hello from ${random_pet.name.id}\n"
}

output "name" {
  value = random_pet.name.id
}

resource "null_resource" "marker" {}
