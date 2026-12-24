# Your turn

Save a plan, then apply exactly that plan.

1. Change `input` to `"v3"`.
2. `terraform plan -out=tfplan`
3. `terraform apply tfplan`. Predict first: will apply ask you to type yes?

## How to know you got it right
- `plan -out` ends with "Saved the plan to: tfplan".
- `apply tfplan` does not ask: the plan was already reviewed. It applies exactly what was saved.
- Delete `tfplan` afterwards. Saved plans contain values in plain text and must never be committed.

Compare with `solution/` only after you have tried.
