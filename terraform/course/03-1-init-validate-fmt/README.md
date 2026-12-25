# 3.1 terraform init, validate and fmt

Video: Terraform course, lesson 3.1 (link added when published)

## Goal
After this lab you can prepare a folder with `init`, find a mistake with `validate`, fix the layout with `fmt`, and check formatting the way a pipeline does with `fmt -check`.

## What you need
- Terraform 1.11 or later, or OpenTofu 1.11 or later (replace `terraform` with `tofu`)
- Nothing else: this lab runs on your machine, with no cloud account.

Cost: free. Time: about 20 minutes.

## Steps
The code in `start/` has two deliberate problems.

| # | Do this | What to expect |
| --- | --- | --- |
| 1 | `cd start`, read `main.tf` and guess what validate will complain about. Then `terraform init` | Initialized. init does not check your code's arguments |
| 2 | `terraform validate` | `Error: Unsupported argument`, with the file and line, and "Did you mean "length"?" |
| 3 | Fix the spelling in `main.tf`, then `terraform validate` | "Success! The configuration is valid." |
| 4 | `terraform fmt -check` | Prints `main.tf` and exits with an error code: the file needs formatting |
| 5 | `terraform fmt` | Prints `main.tf`: the file was rewritten. Indentation and `=` signs are lined up |
| 6 | `terraform fmt -check` | Prints nothing: everything is formatted |

To see the exit code after step 4: `echo $?` in bash, or `$LASTEXITCODE` in PowerShell. Pipelines use that code to fail a check.

## Check your work
`terraform validate` says the configuration is valid, and `terraform fmt -check` prints nothing.

## Your turn
Open `exercise.md`.

## Cleanup
Nothing was created. If you applied, run `terraform destroy` and type `yes`.
