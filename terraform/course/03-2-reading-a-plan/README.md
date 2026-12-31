# 3.2 Reading a Terraform plan

Video: Terraform course, lesson 3.2 (link added when published)

## Goal
After this lab you can read a plan's summary and sections, name each action by its symbol (`+`, `~`, `-`, `-/+`), find the line that forces a replacement, and save a plan with `-out`.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 30 minutes.

## Steps
| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `cd start`, read `main.tf`, `terraform init` | Three resources: a random name, a file that uses it, and `terraform_data`, a small resource built into Terraform that just stores a value |
| 2 | `terraform plan` | Three sections that start with `+`, "will be created", and "Plan: 3 to add, 0 to change, 0 to destroy." `content` shows "(known after apply)" because it uses a name that doesn't exist yet |
| 3 | `terraform apply`, type `yes` | "Resources: 3 added" |

Now make three changes, one at a time. **Before each plan, write down what you think it will say.** Then run `terraform plan` and compare. Apply the changes in steps 4 and 5. In step 6, only look at the destroy plan.

| # | Change | What to expect |
| --- | --- | --- |
| 4 | In `terraform_data.settings`, change `input` from `"v1"` to `"v2"` | `~` "will be updated in-place", `~ input = "v1" -> "v2"`, "1 to change" |
| 5 | In `random_pet.name`, change `length` from 2 to 3 | `-/+` "must be replaced", `# forces replacement` on the `length` line. The file is replaced too, because its content depends on the name |
| 6 | Run `terraform plan -destroy` (don't apply) | Every section has `-`, "will be destroyed" |

## Check your work
After step 5 is applied, `terraform plan` says "No changes."

## Your turn
Open `exercise.md`.

## Cleanup
Run `terraform destroy`, read the plan, and type `yes`. Delete any saved plan file: it contains your configuration and values in plain text.
