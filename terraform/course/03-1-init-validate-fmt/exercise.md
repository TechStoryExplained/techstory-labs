# Your turn

Add a provider and see why init has to run again.

1. Add a third provider to `required_providers`: `null = { source = "hashicorp/null", version = "~> 3.2" }`, and a resource `resource "null_resource" "marker" {}`.
2. Run `terraform plan` without running init. Predict first: what happens?
3. Run a plain `terraform init`, then `terraform plan` again.

## How to know you got it right
- Step 2 fails with "Inconsistent dependency lock file": the new provider is required but not in the lock file. The message suggests `terraform init -upgrade`.
- Step 3: a plain `terraform init` is enough. It adds the new provider and leaves the others at their locked versions. `-upgrade` would also move the other providers to newer versions.

Compare with `solution/` only after you have tried.
