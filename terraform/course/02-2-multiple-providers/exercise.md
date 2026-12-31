# Your turn

Add a second configuration of the local provider with an alias, and use it for one new file.

1. Add a `provider "local"` block with `alias = "second"`.
2. Add a `local_file` called `copy` that writes the same name to `out/copy.txt`, with `provider = local.second`.
3. Apply. Before you open `terraform.tfstate`, guess what the `"provider":` line of each file will say. Then look at the `"provider":` line of `local_file.copy` and check.

The local provider has no settings, so the alias changes nothing visible about the file. The point is how it is wired up; with azurerm, the second configuration would have, for example, another subscription.

## How to know you got it right
- The plan says "Plan: 1 to add".
- In the state, `local_file.copy` has `"provider": "provider[\"registry.terraform.io/hashicorp/local\"].second"`, and the other file has no `.second`.

Compare with `solution/` only after you have tried.
