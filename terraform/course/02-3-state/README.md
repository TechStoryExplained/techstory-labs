# 2.3 Terraform state

Video: Terraform course, lesson 2.3 (link added when published)

## Goal
After this lab you can find a resource in a state file, explain what Terraform does when the state is missing, and keep the state safe.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 25 minutes.

## Steps
| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `cd start`, `terraform init`, `terraform apply`, type `yes` | "Resources: 2 added": a random name and a file `out/hello.txt` that contains it |
| 2 | Open `terraform.tfstate` | JSON with `"version": 4`, a `serial`, and a `resources` list |
| 3 | Find `random_pet` in `resources` | Its `type`, `name`, `provider`, and under `instances`, `attributes` with the `id`: the same name as in the file |
| 4 | Move the state aside (only ever in this throwaway local lab: never move, rename or delete real state to experiment): `mv terraform.tfstate saved.tfstate` (PowerShell: `Move-Item terraform.tfstate saved.tfstate`) | The resources still exist (the file is still there) |
| 5 | `terraform plan` | "Plan: 2 to add": with no state, Terraform has no record of anything, so every block looks new |
| 6 | **Do not apply now.** Predict what the plan will say once the state is back. Then put it back: `mv saved.tfstate terraform.tfstate` | |

If you had applied in step 6, Terraform would make a new random name and overwrite `out/hello.txt`. On Azure, resources with fixed names would fail with "already exists".

## Check your work
Run `terraform plan`. It says "No changes."

## Your turn
Open `exercise.md`.

## Cleanup
Run `terraform destroy`, type `yes`. Then look at `terraform.tfstate` again: the `resources` list is empty, and `terraform.tfstate.backup` holds the previous version.

Never commit state files to Git. This repository's `.gitignore` already excludes them.
