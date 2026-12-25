# 1.1 What infrastructure as code is

Video: Terraform course, lesson 1.1 (link added when published)

## Goal
After this lab you can build a small "environment" from code, see what happens when someone changes it by hand, and let Terraform put it back. The environment here is three text files, so it runs on your machine; the idea is the same for Azure resources.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 25 minutes.

## Steps
| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `cd start` and read `main.tf` | Three `local_file` blocks: each one describes a file that should exist, and what is in it |
| 2 | `terraform init` | "Terraform has been successfully initialized!" |
| 3 | `terraform apply`, read the plan, type `yes` | "Apply complete! Resources: 3 added". A folder `env/` with three files |
| 4 | Delete `env/firewall.txt` by hand | The "environment" is now missing its firewall rule, like the copy in the video |
| 5 | Write down what you think the plan will say, then run `terraform plan` | Terraform notices: `local_file.firewall will be created`, "Plan: 1 to add" |
| 6 | `terraform apply`, type `yes` | The file is back, with the same content |

Why step 5 works: Terraform keeps a record (its state) of the files it created. During the plan it checks them, sees one is gone, and plans to create it again.

## Check your work
Run `terraform plan`. It says "No changes. Your infrastructure matches the configuration."

## Your turn
Open `exercise.md`.

## Cleanup
Run `terraform destroy`, read the plan, and type `yes`. The `env/` folder's files are removed.
