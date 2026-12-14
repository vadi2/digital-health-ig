## What it does

Adds the `UZCoreEvidenceRequestTask` profile (`uz-core-evidence-request-task`). It records a request to collect evidence that a Ministry of Health employee creates in the PHR administration panel. The request is based on selected patient cases (UZ Core Condition) or specimen test results (UZ Core Observation). The PR adds the codes `evidence-request` and `evidence-basis` to `task-codes-cs`, intro and notes pages in en/ru/uz, an example, and changelog entries.

Build of the PR head `81911b0` (this already includes the changelog-sort fix, but not the notes-page fix): SUSHI 0 errors, 0 warnings. IG Publisher QA: 0 errors, 0 warnings, 0 broken links, the same as upstream main @4812994, so there are no new QA errors or warnings. One rendering defect does not show up in QA: on the en intro page, a stray `{:}` line after the Statuses table makes kramdown print the table as raw `|` text (see `shot-2.png`). The ru and uz pages render the table correctly.

- `shot-1.png`: the top of the new profile page, with its description and intro.
- `shot-2.png`: the en intro further down, showing the Statuses table as raw text, followed by the first JSON step.

## Mechanical fixes applied

- Moved the new changelog entry to its alphabetical place in en and uz. In uz this also restores the missing blank line before the UZ Core Flag entry. The ru entry was already in the right place.
- Added the standard CapabilityStatement closing line (`#Task1-61`) to the notes page in en/ru/uz (a34f0bc, not yet in the PR head). The built `en/`, `ru/` and `uz/` CapabilityStatement-DHPCapabilityStatement.html pages each contain `id="Task1-61"`, so the commit is valid as-is.

## Feedback

- **`evidence-basis` becomes a valid task type.** `evidence-basis` is an `input.type` code, but the PR adds it to `task-codes-cs`. `TaskCodesVS` includes that whole code system and is bound `required` to `Task.code` in both UZCoreReferralApprovalTask and this profile, so a Task whose type is "basis of the evidence collection request" now validates. Put input-type codes in their own CodeSystem/ValueSet, or keep `TaskCodesVS` limited to the task-type codes.
- **Nobody is named as asking or doing the task.** The profile constrains neither `requester` nor `owner` (nor `for`), and the intro says performers are not tracked. A request to collect evidence that names no one to collect it is hard for any other system to act on. At minimum, `requester` should be `only Reference(UZCorePractitionerRole)` and `owner` constrained to UZ Core profiles once the answer below is known.

## Questions for the author

- What does "evidence" (dalil / доказательства) mean here: an epidemiological investigation, quality-control follow-up, or legal evidence? The answer decides whether Task is the right resource and what the code should be called.
- Who actually collects the evidence once the request is created: a polyclinic, a laboratory, the sanitary-epidemiological service? Should that be recorded in `owner`?
- Can one request cover cases from several patients (the example links Conditions and Observations of two different patients)? If it always concerns one patient, `for` should be required and constrained to UZCorePatient.
- Is this workflow specific to the PHR administration panel, or will other systems create such requests? If other systems will, the Description should state the general purpose first, with the PHR panel only as a "such as" example (modelling-guidelines §2.2).
