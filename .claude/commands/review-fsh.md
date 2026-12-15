---
description: Review FSH changes on a branch or PR - hands off to the repo's own review skill when it has one, otherwise runs the FSH reviewer agents
argument-hint: "[PR number | base branch] [csv|guidelines|practices|qa|all]"
allowed-tools: ["Bash", "Glob", "Grep", "Read", "Agent", "Task", "Skill"]
---

# FSH review

**Arguments:** "$ARGUMENTS" - an optional PR number or base branch, then optional review aspects.

## 0. Project review skill first

Look for a project-specific review skill in this checkout and in the main
checkout - `.claude/` is often gitignored or untracked, so a linked worktree
does not have it:

```bash
top=$(git rev-parse --show-toplevel)
main=$(dirname "$(git rev-parse --path-format=absolute --git-common-dir)")
ls "$top"/.claude/skills/*/SKILL.md "$main"/.claude/skills/*/SKILL.md 2>/dev/null
```

If the skill was found only in the main checkout, its relative paths
(`.claude/skills/<name>/scripts/...`, `references/...`) resolve there: run its
scripts by absolute path from the current checkout, so they still review this
worktree.

If one exists whose description says it reviews pull requests to this IG (today:
`review-dhp-pr` in `digital-health-ig` and `digital-health-integration`), **read
that SKILL.md and follow it instead of the rest of this file**, passing on the PR
number or base from the arguments. With no PR number, it reviews the local
checkout, uncommitted work included. It already orchestrates the agents below and
knows which of them do not apply to that repo. Stop here.

Otherwise continue with the generic review.

## 1. Scope

Base branch: the argument if given, else the remote default branch
(`git symbolic-ref --short refs/remotes/origin/HEAD`, e.g. `origin/main`). For a
PR number, `gh pr checkout <N>` first and use the PR's base.

Changed files are everything since the branch left the base, including
uncommitted work, and nothing that only changed on the base:

```bash
git diff --name-only "$(git merge-base <base> HEAD)"
git ls-files --others --exclude-standard
```

Never use `git diff <base>` alone - it also lists files the base changed after
the branch was cut, and the review then covers someone else's work.

From that list, take the `.fsh` files and `sushi-config.yaml`. If there are none,
say so and stop. Read `fhirVersion` from `sushi-config.yaml`.

## 2. Aspects

| Aspect | Agent | Runs when |
|---|---|---|
| `guidelines` | fsh-modelling-guidelines-reviewer | `modelling-guidelines.md` exists in the repo root |
| `practices` | fsh-best-practices-reviewer | always |
| `csv` | fsh-csv-fidelity-checker | source CSVs exist for the changed FSH (`.csv/`, `input/excel/`) |
| `qa` | fsh-qa-issues-checker | `output/qa-eslintcompact.txt` exists |
| `all` (default) | every agent whose condition holds | |

Before launching `qa`: if `output/qa.json` is older than the newest changed FSH
file, the report describes another build. Rebuild with `ig-watch <ig-folder>` and
wait for it with `ig-watch wait <ig-folder>` (in the background), or tell the
agent the report is stale.

## 3. Launch

Launch the applicable agents in parallel (one message, several Agent calls). Give
each one:

- the full paths of the changed FSH files, and the base they were diffed against
- the FHIR version
- `guidelines`: the path to `modelling-guidelines.md`
- `csv`: which CSV each FSH file is generated from
- `qa`: whether the QA report is fresh

## 4. Verify, then report

Agent findings are claims. Open the cited file and line and confirm each one
before reporting it; drop what does not hold up, and drop anything on a line the
branch did not change unless the change made it wrong.

```markdown
# FSH review

## Must fix
- [agent] issue - file:line

## Should fix
- [agent] issue - file:line

## Suggestions
- [agent] suggestion - file:line

## Strengths
- what the change does well
```

Report as text. Post to GitHub only if asked.
