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

resource "random_pet" "project" {
  prefix = "myproject"
  length = 2
}

resource "local_file" "welcome" {
  filename = "${path.module}/out/welcome.txt"
  content  = "Welcome to ${random_pet.project.id}\n"
}

output "project_name" {
  value = random_pet.project.id
}
