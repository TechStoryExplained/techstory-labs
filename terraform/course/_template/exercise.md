# Your turn

Change the prefix from `lab` to a word of your own (the solution uses `techstory`) and make the generated name three words long instead of two.

Before you apply, predict what the plan will say: how many resources are added, changed or destroyed, and why.

## How to know you got it right
- The plan replaces the name (1 to add, 0 to change, 1 to destroy). Changing `length` or `prefix` forces a new value.
- After apply, `terraform output` shows your prefix followed by three words.

Compare with `solution/` only after you have tried.
