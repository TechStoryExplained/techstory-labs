# 3.3 Apply and destroy, safely

Video: Terraform course, lesson 3.3 (link added when published)

## Goal
After this lab you can apply and destroy safely: check where you are first, read what each command asks before it acts, and prove afterwards that everything is gone.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 25 minutes.

## Steps
| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `cd start`, then `pwd` (PowerShell: `Get-Location`) | You are in this lab's `start` folder. Always check this before apply or destroy |
| 2 | `terraform init`, then `terraform apply` | The plan, then "Do you want to perform these actions?" and "Only 'yes' will be accepted to approve." |
| 3 | Type `no` | "Apply cancelled." Nothing was changed |
| 4 | `terraform apply`, type `yes` | Progress lines for each resource, then "Apply complete! Resources: 3 added, 0 changed, 0 destroyed." and the output |
| 5 | Change `input` to `"v2"`, `terraform apply`, type `yes` | "Resources: 0 added, 1 changed, 0 destroyed." |
| 6 | `terraform destroy` | Every section has `-`, then "Do you really want to destroy all resources?" |
| 7 | Before you type `yes`, say how many resources the summary should show. Then type `yes` | "Destroy complete! Resources: 3 destroyed." |

For Azure labs later in the course, also check the subscription before step 2: `az account show --output table`. Terraform uses that subscription unless the provider block or `ARM_SUBSCRIPTION_ID` names another.

## Check your work
- `terraform state list` prints nothing.
- `terraform plan -destroy` says "No changes. No objects need to be destroyed."
(A normal `terraform plan` would propose to create everything again: the code still describes it.)

## Your turn
Open `exercise.md`. Then try the chapter 3 challenge in `challenge.md`: your own configuration from an empty folder, with hints if you get stuck. It's the start of the project you'll grow in chapter 4.

## Cleanup
Done in step 7. If you stopped early, run `terraform destroy` and type `yes`.
