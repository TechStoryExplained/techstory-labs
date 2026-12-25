# Your turn

Run the same lab with OpenTofu instead of Terraform: in a fresh copy of `start/`, use `tofu init`, `tofu apply` and `tofu destroy`.

Before you start, predict: will the output name be the same as the one Terraform printed?

## How to know you got it right
- `tofu apply` creates one resource and prints a name.
- The name is different from Terraform's: each apply in a new folder makes a new random name, because the two runs keep separate state.
- `tofu destroy` removes it.
