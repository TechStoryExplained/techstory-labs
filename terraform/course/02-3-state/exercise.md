# Your turn

Use Terraform's own commands to read the state, instead of opening the file.

1. Run `terraform state list`. Predict first: how many lines?
2. Run `terraform state show random_pet.name`.
3. Run `terraform show`.

## How to know you got it right
- `state list` prints two addresses: `local_file.hello` and `random_pet.name`.
- `state show random_pet.name` prints the resource with its `id`, `length` and `prefix`.
- These commands read the state safely. You never need to edit `terraform.tfstate` by hand.

The solution is the same code as start; this exercise is about the commands.
