# 1.2 Declarative vs imperative

Video: Terraform course, lesson 1.2 (link added when published)

## Goal
After this lab you can describe a result with `count`, change your mind, and predict what Terraform's plan will do before you run it. Each "storage account" here is a text file, so the lab runs on your machine.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 20 minutes.

## Steps
| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `cd start` and read `main.tf` | One block with `count = 3`. `count.index` is 0, 1 and 2, so `count.index + 1` gives the names 1, 2 and 3 |
| 2 | `terraform init` | "Terraform has been successfully initialized!" |
| 3 | `terraform apply`, read the plan, type `yes` | "Plan: 3 to add". Three files in `accounts/` |
| 4 | Write down what you think the plan will say if `count` becomes 2 | Your prediction |
| 5 | Change `count = 3` to `count = 2`, then `terraform plan` | `local_file.account[2] will be destroyed`, with the reason "index [2] is out of range for count", and "Plan: 0 to add, 0 to change, 1 to destroy." |
| 6 | `terraform apply`, type `yes` | `accounts/stlabdev3.txt` is gone |

You never wrote a delete step. You changed what should exist, and Terraform worked out the rest.

## Check your work
Run `terraform plan`. It says "No changes."

## Your turn
Open `exercise.md`.

## Cleanup
Run `terraform destroy`, read the plan, and type `yes`.
