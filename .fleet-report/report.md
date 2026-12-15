# Triage: uzinfocom-org/digital-health-ig PR 553

Bucket: **mergeable_now**. CI green (versions, sushi, ig-publisher), merges cleanly with main, SUSHI 0 errors, no fixes made.

## What it does
Replaces `innerHTML` string building in three theme scripts (`ig-search.js`, `dhp-copy.js`, `architecture-diagram.js`) with DOM APIs (`createElement`, `createElementNS`, `replaceChildren`), so index data only ever reaches the page as text nodes.

## Blocking for the author
None

## Mechanical fixes
None

## Other findings
- Checked in Chromium with a synthetic search index: old and new `ig-search.js` produce identical chips and result tables, including filtering by type and escaping of `<`, `&`, `"` in titles and terms. The one difference is an improvement: a missing details value (NamingSystem row without `row[1]`, ConceptMap row without a comment) now renders as an empty cell instead of the literal text `undefined` or `null`.
- The `&#8594;` entity became a literal arrow character; that relies on the page being served as UTF-8, which the IG pages already are and which the file already relied on for its regex characters.
- `architecture-diagram.js` now keeps the original default panel nodes and reinserts them, which behaves the same and also keeps any listeners on them.
- No changelog entry needed: no user-visible change, same as the earlier internal script refactor e81a43e.
- No FSH, translations or ignoreWarnings in the diff, so the FSH reviewer agents had nothing in scope; `pr-checks.sh` is clean on every check.
