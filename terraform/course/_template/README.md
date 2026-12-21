# <Lesson number> <Lesson title>

Video: <link when published>

## Goal
After this lab you can <one concrete skill, for example: read a plan and say what will be created, changed and destroyed>.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later
- <Azure subscription, or "nothing else: this lab runs on your machine">

Cost: <free | about X per hour while running>. Time: about <N> minutes.

## Steps
| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `cd start` then `terraform init` | "Terraform has been successfully initialized!" |
| 2 | `terraform plan` and read it | Plan: 1 to add, 0 to change, 0 to destroy. |
| 3 | `terraform apply`, read the plan again, type `yes` | Apply complete! Resources: 1 added. |
| 4 | `terraform output` | A generated name, for example `lab-calm-otter`. |

## Check your work
Run `terraform plan`. It should say "No changes."

## Your turn
Open `exercise.md`.

## Cleanup
Run `terraform destroy`, read the plan, and type `yes`.
