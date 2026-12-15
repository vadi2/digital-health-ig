# Triage: digital-health-ig PR 537, Add blood service and hospital location types

## What it does
Adds 11 hospital and blood service department codes (organ0001.00146 Qon tayyorlash boʻlimi / Blood collection department to organ0001.00156 Palliativ yordam boʻlimi / Palliative Care Department) to the location types CodeSystem, with changelog lines. All of it already reached main through #543 (commit 2dabeb6, same author), so the PR's diff against main is now empty.

## Blocking for the author
- Superseded by #543: `git diff upstream-main...pr-537` is empty and `pr-checks.sh` reports no changed files. Close the PR as superseded instead of merging; merging would only add the seven merge commits.

## Mechanical fixes
None

## Other findings
- SUSHI on the PR head: 0 errors, 0 warnings. CI green, no conflicts with main.
- The content review and the two FSH reviewer agents were skipped: there is no diff to review. The content itself was reviewed (or not) as part of #543.
