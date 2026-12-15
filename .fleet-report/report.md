# Triage: digital-health-ig PR 541 (UZCoreEvidenceRequestTask)

Bucket: **author**. Head before: a34f0bc. SUSHI errors: 0 before, 0 after. CI was green.

## What it does

Adds a Task profile for a request to collect evidence that a Ministry of Health employee creates in the PHR administration panel, with the selected Conditions or Observations as inputs. Adds two codes to task-codes-cs, `evidence-request` (Evidence collection request) and `evidence-basis` (Basis of the evidence collection request), plus en/ru/uz pages and changelog entries.

## Blocking for the author

- The profile is scoped to one use case (Id `uz-core-evidence-request-task`, Title "UZ Core Task Evidence Request", a narrow Description, a fixed `code`). Guidelines 2.2 ask for a generic `uz-core-task` / "UZ Core Task" with use cases after "such as". The released referral-approval Task does not set a precedent (breaking-change kind 1).
- `evidence-basis` (Basis of the evidence collection request) is an input type placed in the task-type CodeSystem. TaskCodesVS includes the whole system and the released UZCoreReferralApprovalTask binds `code` to it as required, so both new codes become valid there too.
- `input` is fixed as a whole to one type and two reference targets, with no open slice (guideline 4). `requester` is not Must Support, so who created the request is not recorded. The author should decide on both.

## Mechanical fixes

- e2b150e: merged main (0.15.0 was released since the PR branched). The PR's changelog entry is moved into "In development > Added" in en/ru/uz at its sorted place.

## Other findings

- The `status` short and the intro table list 4 statuses, but the required TaskStatusVS binding allows all of them. Narrow the binding with a reason, or reword.
- `statusReason` is Must Support, but no example instance shows a cancelled request.
- Both example references exist and conform: `example-headache` to UZCoreCondition and `cbc-panel-example` to UZCoreObservation.
