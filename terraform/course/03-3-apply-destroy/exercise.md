# Your turn

Show that destroy only removes what this state knows about.

1. Apply again (`terraform apply`, `yes`).
2. Create a file by hand: `out/handmade.txt` with any text.
3. Run `terraform destroy`. Predict first: is `handmade.txt` in the plan?

## How to know you got it right
- The plan lists only the three resources Terraform created. `handmade.txt` is not mentioned.
- After destroy, `out/handmade.txt` is still there. Terraform doesn't clean up what isn't in its state, so delete it yourself.

The solution is the code after step 5.
