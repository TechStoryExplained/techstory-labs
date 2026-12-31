# 0.3 Set up your environment

Video: Terraform course, lesson 0.3 (link added when published)

## Goal
After this lab you know that Terraform, OpenTofu, the Azure CLI, Git and VS Code are installed and working, and you have run your first `init`, `apply` and `destroy`.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 20 minutes.

Install the tools first: [SETUP.md](../SETUP.md) has every command for Windows, macOS and Linux, the VS Code settings, and the Azure sign-in.

## Steps
Open a **new** terminal after installing, so it finds the new tools.

| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `terraform version` | `Terraform v1.x.x` and your platform, for example `on windows_amd64` |
| 2 | `tofu version` | `OpenTofu v1.x.x` and your platform |
| 3 | `az version` | A small JSON block with `"azure-cli"` and its version |
| 4 | `git --version` | `git version 2.x` |
| 5 | `git clone https://github.com/TechStoryExplained/techstory-labs.git` then `cd techstory-labs/terraform/course/00-3-setup/start` | You are in the lab folder |
| 6 | `terraform init` | "Terraform has been successfully initialized!" |
| 7 | `terraform apply`, read the plan, type `yes` | "Apply complete! Resources: 1 added", and an output like `name = "lab-calm-otter"` |

## Check your work
Run `terraform plan`. It says "No changes." If any version command says the command is not found or not recognised, close the terminal, open a new one and try again.

## Your turn
Open `exercise.md`.

## Cleanup
Run `terraform destroy`, read the plan, and type `yes`. Every lab in this course ends this way.

## Azure (only when you reach chapter 5, or now if you already have a personal subscription)
See [SETUP.md, Azure](../SETUP.md#azure-from-chapter-5): which subscription to use, `az login`, and the budget alert.
