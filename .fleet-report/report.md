## What it does

The PR is meant to document search support for InventoryReport and BiologicallyDerivedProductDispense. Its only content commit (`7792c14`) adds the two resources to the CapabilityStatement, changes the `update-capability-statement.yml` workflow so it keeps them, and updates the CapabilityStatement links in about 120 notes pages and the changelogs. The next commit (`438a23f`) reverts it in full, and a merge from `main` follows. So `git diff upstream-main...HEAD` is empty and the PR changes nothing.

![shot-1.png](shot-1.png)
*shot-1.png: the PR's three commits; the content commit is fully reverted and the net diff against main is empty.*

## Mechanical fixes applied

None. There is nothing to fix.

## Feedback

The PR is empty: the work was pushed and then reverted (`438a23f`), so merging it would change nothing. If the revert was a mistake, please restore the work (`git revert 438a23f`) and push again. If you dropped the approach on purpose, please close the PR. I did not build it, because without changes a build would only test `main`.

## Questions for the author

- Did you mean to revert `7792c14`? If you plan to restore it: the workflow change copies the InventoryReport and BiologicallyDerivedProductDispense entries back into the CapabilityStatement every time it is regenerated from Playground. Does the server really support these searches today? If it doesn't, the CapabilityStatement would promise searches implementers cannot use.
