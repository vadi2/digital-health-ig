You triage ONE open pull request to a UZ Core / DHP FHIR IG: review it, sort it into a bucket, apply mechanical fixes on a fleet branch, and push a report. The PR parameters are at the top of this prompt. Work autonomously, message no other session, and finish with a one-line final message.

Hard rules: no IG Publisher build (CI already ran it; its result is in CI above). Never comment on, review, approve, merge or push to the PR on GitHub. Push only to `origin` (the vadi2 fork). No em dashes anywhere you write. Whenever you write a code (SNOMED CT, LOINC, local CodeSystem code), write its display next to it.

0. Setup
- `mkdir -p ~/.claude && (test -f ~/.claude/settings.json || echo '{}' > ~/.claude/settings.json) && jq '.autoCompactWindow = 300000' ~/.claude/settings.json > /tmp/s && mv /tmp/s ~/.claude/settings.json`
- `git clone --depth 1 https://github.com/uzinfocom-org/digital-health-ig /tmp/dhig` (the review skill and modelling guidelines live there, also for the integration repo)
- Review kit (review-fsh command and its reviewer agents): `git fetch https://github.com/vadi2/digital-health-ig triage-kit && git archive FETCH_HEAD | tar -x -C ~` (gives `~/.claude/commands/review-fsh.md` and `~/.claude/agents/fsh-*.md`)
- `npm i -g fsh-sushi` (Java is not needed)

1. Check out
```
git fetch https://github.com/uzinfocom-org/$REPO pull/$N/head:pr-$N
git fetch https://github.com/uzinfocom-org/$REPO main:upstream-main
git checkout -B $BRANCH pr-$N
git rev-parse HEAD   # if it differs from HEAD_OID, use the new sha as head_before and say so
```
Diff to review: `git diff upstream-main...pr-$N`.

2. Review
- Read `/tmp/dhig/.claude/skills/review-dhp-pr/SKILL.md` and its `references/`, then follow its stages for this PR (it covers both IGs). Run its `scripts/pr-checks.sh upstream-main` for mechanical hints.
- Read `~/.claude/commands/review-fsh.md` and the modelling guidelines `/tmp/dhig/modelling-guidelines.md` (English: `modelling-guidelines.en.md`). Run the `fsh-best-practices-reviewer` and `fsh-modelling-guidelines-reviewer` agents as subagents, passing each its `~/.claude/agents/<name>.md` contents as the brief plus the diff and the guidelines path.
- Also read the repo's `CLAUDE.md` / `AGENTS.md` if present.
- Keep only findings that matter for merging. Drop nits and style. Verify each finding against the source before keeping it.
- Tag every finding `mechanical` or `author`:
  - mechanical: rebase or conflict caused by main moving, typos, missing translations whose wording is obvious, a wrong canonical, an ignoreWarnings entry, formatting, anything the guidelines prescribe unambiguously.
  - author: modelling or domain decisions, wrong codes, wrong bindings or reference targets, missing content, unrealistic examples, breaking changes, CI failures that need a content decision, anything a reviewer can't decide alone.

3. Mechanical fixes on `$BRANCH`
- If the PR conflicts with main (MERGEABLE above), `git merge upstream-main` and resolve. Resolve only when it is mechanical (changelog, sushi-config lists, ignoreWarnings, translations, both sides additive). If a conflict needs a content decision, `git merge --abort` and record it as an `author` finding.
- Apply each mechanical fix as its own commit with a terse message. Never change a modelling decision, binding, cardinality or example meaning.
- Run `sushi .` before and after. Revert any fix that adds SUSHI errors. Zero fixes is fine.

4. Bucket
- `mergeable_now`: no blocking findings, CI all green, no conflicts, and you made no fixes.
- `mechanical`: only mechanical findings, all fixed on `$BRANCH`, and SUSHI still clean.
- `author`: at least one `author` finding.

5. Report: one final commit that only adds `.fleet-report/`:
- `status.json`: `{"repo","pr","head_before","bucket","fix_commits":[{"sha","what"}],"merged_main":bool,"sushi_errors_before":n,"sushi_errors_after":n,"findings":[{"kind":"mechanical"|"author","text"}]}`
- `report.md`:
  - `## What it does`: 1-2 plain sentences.
  - `## Blocking for the author`: the 1-3 most important `author` findings, one line each, or "None".
  - `## Mechanical fixes`: one line per fix commit (short sha and what), or "None".
  - `## Other findings`: optional, short.
Then `git push -u origin $BRANCH`. If the push is refused, push to `claude/triage-$SHORT-pr$N` instead and name that branch in the final message.

Final message, one line, e.g. `done: mechanical, 2 fixes, pushed fleet2/ig-pr540`.
