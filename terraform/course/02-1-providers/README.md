# 2.1 Providers, version pinning and the lock file

Video: Terraform course, lesson 2.1 (link added when published)

## Goal
After this lab you can write a `required_providers` block with a version constraint, read the lock file that `terraform init` creates, and upgrade a provider on purpose with `terraform init -upgrade`.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 25 minutes.

## Steps
| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `cd start` and read `main.tf` | `required_providers` asks for `hashicorp/random` with `version = "~> 3.7.0"`: any 3.7.x, but not 3.8 |
| 2 | `terraform init` | "Finding hashicorp/random versions matching "~> 3.7.0"", then "Installed hashicorp/random v3.7.x", and a message that a lock file was created |
| 3 | Open `.terraform.lock.hcl` | The exact `version` that was picked, the `constraints` it was picked under, and a list of `hashes` (checksums) |
| 4 | Look inside `.terraform/providers/` | The downloaded provider program |

Why it matters: the lock file goes into Git with your code. Anyone who runs `terraform init` on this code later gets the same version, even when newer ones exist.

## Check your work
Run `terraform init` again. It reuses the version in the lock file: "Reusing version 3.7.2 of hashicorp/random from the dependency lock file" (your version may differ).

## Your turn
Open `exercise.md`.

## Cleanup
Nothing was created, so there is nothing to destroy. Delete the `.terraform/` folder if you like; it is downloaded again by `terraform init`.
