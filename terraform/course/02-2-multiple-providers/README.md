# 2.2 Using several providers in one configuration

Video: Terraform course, lesson 2.2 (link added when published)

## Goal
After this lab you can declare two providers, connect their resources with a reference, tell which provider handles each resource, and wire up a provider alias. The video uses azurerm and random; this lab uses random and local, so it runs on your machine.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 25 minutes.

## Steps
| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `cd start` and read `main.tf` | Two providers in `required_providers`. `random_pet` makes a name; `local_file` writes it into a file |
| 2 | Find the reference `random_pet.name.id` in the `local_file` block | This is how the two providers' resources connect. Terraform creates the name first, then the file |
| 3 | `terraform init` | Both providers installed; the lock file lists both |
| 4 | `terraform apply`, type `yes` | "Resources: 2 added". `out/name.txt` contains the random name |
| 5 | Open `terraform.tfstate` and find `"provider":` for each resource | `random_pet` uses `provider["registry.terraform.io/hashicorp/random"]`, `local_file` uses `provider["registry.terraform.io/hashicorp/local"]` |

The prefix of each resource type, `random_` or `local_`, tells Terraform which provider handles it.

## Check your work
Run `terraform plan`. It says "No changes."

## Your turn
Open `exercise.md`.

## Cleanup
Run `terraform destroy`, read the plan, and type `yes`.
