# Your turn

**Part 1: change something yourself.** Open `main.tf`. It has three blocks: `terraform` says which provider the code needs, `random_pet` asks that provider for a random name, and `output` prints the name after apply. Change `prefix = "lab"` to your own word, for example your name. Before you run anything, predict: will Terraform update the name in place, or replace it? Then run `terraform plan` and check. (It's replaced: the `-/+` and "forces replacement" lines show why. Lesson 3.2 explains how to read them.) Apply it, look at the new name, then `terraform destroy`.

**Part 2: same lab, other tool.** Run the same lab with OpenTofu instead of Terraform: in a fresh copy of `start/`, use `tofu init`, `tofu apply` and `tofu destroy`.

Before you start, predict: will the output name be the same as the one Terraform printed?

## How to know you got it right
- `tofu apply` creates one resource and prints a name.
- `terraform plan` after your prefix change shows `1 to add, 0 to change, 1 to destroy`, and the new name starts with your word.
- Normally the OpenTofu name is different from Terraform's: each folder has its own state, so each apply generates a new random name.
- `tofu destroy` removes it.
