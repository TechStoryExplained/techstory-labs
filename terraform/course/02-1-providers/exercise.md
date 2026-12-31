# Your turn

Loosen the constraint and upgrade on purpose.

1. Change `version = "~> 3.7.0"` to `version = "~> 3.7"` (any 3.x from 3.7 up).
2. Run a plain `terraform init`. Predict first: does the version in the lock file change?
3. Run `terraform init -upgrade`. Predict again.

## How to know you got it right
- Step 2: the lock file still says 3.7.x. A plain init keeps the recorded version as long as it still matches the constraint.
- Step 3: init picks the newest 3.x, and the lock file's `version`, `constraints` and `hashes` change. In Git this shows up as a change someone can review.

Compare with `solution/` only after you have tried.
