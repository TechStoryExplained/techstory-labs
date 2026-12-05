# What Is Terraform? Companion lab

This folder reproduces the example from the Tech Story video "What Is Terraform?". It creates one empty Azure resource group, changes a tag, shows drift, and removes it again.

## Before you start (safety)
- Use a disposable Azure subscription, or a non-production subscription where you are explicitly allowed to create a fresh, dedicated resource group.
- You need permission to create and delete resource groups at subscription scope (for example the Contributor role on the subscription). Rights on an existing resource group are not enough.
- `rg-demo` must not already exist in that subscription. Keep the group empty except for this lab.
- Keep the provider's resource group deletion safeguard enabled (`prevent_deletion_if_contains_resources`, on by default). Do not change it.
- If Azure Policy adds tags or blocks the creation, do not bypass it. Use another authorized lab environment.
- Work in a clean, empty local folder that contains only `main.tf` from this lab.

## What you need
- Terraform CLI and Azure CLI installed.
- This folder's `main.tf` (it pins `hashicorp/azurerm` 5.16.0 and has no tags yet).

## Steps
| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `terraform version` | Note your Terraform version. |
| 2 | `az login`, then `az account show` | The subscription shown is the one you intend to use. Switch with `az account set --subscription "<id>"` if not. |
| 3 | Check that no environment variables override the CLI subscription: `env \| grep ARM_` (Linux/macOS) or `Get-ChildItem Env:ARM_*` (PowerShell) | Nothing listed. If `ARM_SUBSCRIPTION_ID` or other `ARM_` variables are set, they can take precedence over the CLI default. |
| 4 | `az group exists --name rg-demo` | `false` |
| 5 | `terraform init`, `terraform fmt -check`, `terraform validate` | Init succeeds, fmt reports nothing, "Success! The configuration is valid." |
| 6 | `terraform plan` and read it. Then `terraform apply`: read the fresh plan it shows, and type `yes` only if it matches | Plan: 1 to add, 0 to change, 0 to destroy. |
| 7 | `terraform plan` | No changes. |
| 8 | Add the tags block below inside the `azurerm_resource_group` resource. Run `terraform plan`. Then `terraform apply`: review the fresh plan and type `yes` only if it shows exactly this one tag change | Plan: 0 to add, 1 to change, 0 to destroy. |
| 9 | In the Azure portal, change the tag `env` on `rg-demo` from `lab` to `prod`. Run `terraform plan`. Then `terraform apply`: review the fresh plan and type `yes` only if it shows just the tag going back from `prod` to `lab` | The plan shows `"prod" -> "lab"`; Plan: 0 to add, 1 to change, 0 to destroy. The tag is `lab` again. |
| 10 | `terraform plan` | No changes. |
| 11 | First check the group is still empty: `az resource list --resource-group rg-demo` should return `[]`. If it lists anything, stop: something else is in the group, and that is not this lab's to delete. Otherwise run `terraform destroy`, read the plan, and type `yes` only if it removes just `azurerm_resource_group.demo` | Plan: 0 to add, 0 to change, 1 to destroy. |
| 12 | `az group exists --name rg-demo` | `false` |

Tags block for step 8 (inside the resource block, after `location`):

```hcl
  tags = {
    env = "lab"
  }
```

## What to commit and what not to
- Commit `main.tf` and, after a successful `terraform init`, the generated `.terraform.lock.hcl` (it records the exact provider version and checksums).
- Never commit state, state backups, lock info, crash logs or saved plans: they can contain sensitive values in plain text. This folder's `.gitignore` covers the usual names.
- This lab never needs `terraform plan -out`. If you do save a plan, put it in `plans/` (ignored): plan files can have any name, so a pattern cannot catch them all.

## Notes
- `-/+` in a plan means a resource will be destroyed and created again (replacement). This lab does not trigger it; changing `name` or `location` would.
- Expected results above come from HashiCorp's documentation. Tech Story has not run this exact file yet (2026-12-05); this note will be updated with the date and Terraform version after the lab run.
