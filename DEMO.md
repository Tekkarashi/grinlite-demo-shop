# Grinlite demo: a broken build, fixed in GitHub Actions

This repository is a tiny order-pricing library (`shop/`, tests in `tests/`) wired to
[Grinlite](https://github.com/Tekkarashi/Grinlite), a CI first responder. When the `tests` workflow fails,
the `Grinlite` workflow starts on its own, finds the line that broke the build by running the tests, asks a
model for a fix, re-runs the tests itself, and pushes the fix to a `grinlite/*` branch with a pull request.
Nothing is merged; a person reviews it.

## The breaking change

`demo/break/` holds a "refactor" commit across four files: seven edits, six harmless, one of them a real bug
(`>=` became `>` in the bulk-discount tiers, so exactly 10 units no longer get the discount). Commit it with:

```powershell
./demo/break.ps1            # PowerShell; or: sh demo/break.sh
```

Then open the **Actions** tab: `tests` fails, then `Grinlite` runs (about 2 to 3 minutes), and a pull request
from `grinlite/fix-*` appears with the receipt. The run's trace and report are attached to the workflow run.

To run it again: `git pull`, then `git revert --no-edit HEAD` and `git push` to get back to green, wait for `tests` to pass, then break again.

## Setup used here

- `.github/workflows/tests.yml`: runs pytest on every push.
- `.github/workflows/grinlite.yml`: the example from Grinlite's `examples/github/`, unchanged.
- Repository secret `ADAPTION_API_KEY` (optional): without it Grinlite still finds the culprit and pushes a
  verified rollback branch, with no model calls.
- Repository setting "Allow GitHub Actions to create and approve pull requests" on, so Grinlite can open the PR.
