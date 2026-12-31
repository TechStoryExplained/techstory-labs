# Chapter 3 challenge: your own configuration from an empty folder

This one has no start code. You write every line yourself, using only what chapters 1 to 3 covered. It's also the start of your own project: in chapter 4 you'll keep building on this folder, so keep it.

## What to build
Make a new, empty folder somewhere outside the lab folders, for example `~/terraform-project`. In it, write a `main.tf` that:

1. Needs Terraform 1.11 or newer, and the `random` and `local` providers from HashiCorp, each pinned so it can't jump to a new major version.
2. Asks the random provider for a pet name with a prefix of your own (your name works).
3. Writes a file `out/welcome.txt` whose text includes that name.
4. Prints the name as an output called `project_name`.

## Then run it like you would at work
1. `terraform init`, then `terraform fmt` and `terraform validate`. Fix anything they report.
2. Before you run `terraform plan`, write down what the summary line should say. Then run it and compare.
3. `terraform apply`, read the plan again, type `yes`. Open `out/welcome.txt`.
4. Change the prefix. Predict: which resources change, and with which symbol? Run `terraform plan` and check, then apply.
5. `terraform destroy`. Predict the count first.

## How to know you got it right
- `validate` says "Success! The configuration is valid."
- The first plan says `Plan: 2 to add, 0 to change, 0 to destroy.`
- After the prefix change the plan says `Plan: 2 to add, 0 to change, 2 to destroy.`: both are replaced, the file too, because its content uses the name.
- `terraform plan -destroy` at the end says "No changes. No objects need to be destroyed."

## Stuck? Hints, one per step
<details><summary>The terraform block</summary>

Lesson 2.1: `required_version`, and a `required_providers` block with a `source` and a `version` for each provider. `~>` with two numbers allows newer minor versions, never a new major one.
</details>

<details><summary>The random name</summary>

Lesson 2.2: the resource type is `random_pet`. It takes `prefix` and `length`.
</details>

<details><summary>The file</summary>

The resource type is `local_file`, with `filename` and `content`. Lesson 2.2 shows how one resource uses another's value: `"${random_pet.<your name>.id}"`. `${path.module}` is the folder your code is in.
</details>

<details><summary>The output</summary>

An `output` block with a `value`. Lesson 0.3's setup lab has one.
</details>

Compare with `challenge-solution/main.tf` only after you've tried. Yours doesn't need to match word for word: if the checks above pass, it works.
