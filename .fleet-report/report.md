# Triage: digital-health-ig PR 533 (UZCoreResearchSubject)

Bucket: **author**. head_before 2f44fa2 (matches). SUSHI 0 errors before and after.

## What it does

Adds the UZ Core ResearchSubject profile for patients joining voluntary research groups in the Patient Portal, with a ru/uz supplement and value set for research-subject-state, three examples (on-study, ineligible, off-study) and a research Consent example.

## Blocking for the author

- Examples and docs reference `ResearchStudy/example-voluntary-research-study`, which does not exist in the IG; add a ResearchStudy example (UZCoreResearchSubject.fsh:50,64,79).
- `example-research-consent` does not say it is a research consent: no `provision.purpose` (for example v3-ActReason#HRESCH healthcare research), `period` or `regulatoryBasis`, all Must Support in UZ Core Consent.
- Examples are not one coherent story: the off-study example is dated 2027-03-01 (future) with no earlier on-study progress entry, its consent is still active, and the ineligible example has no consent.

## Mechanical fixes

- 734d6fc Merge main: changelog conflicts (en/ru/uz) resolved by moving the ResearchSubject entry under In development, since 0.15.0 was released.

## Other findings

- Question, not blocking: `subject only Reference(UZCorePatient)` drops the other R5 targets; confirm patient-only is intended.
- Checked and fine: supplement version 2.0.0 matches THO research-subject-state and translates all 16 codes; the value set equals the base set and the required binding matches R5 base; `Enrollment` is valid in research-subject-state-type 1.0.1; off-study rather than withdrawn follows the maintainer's 10.12 decision (commit 44b32c3).
- Follow-up after merge, not this PR: UZCoreAdverseEvent.fsh:21,45,53 still target base ResearchSubject; narrowing them to UZCoreResearchSubject is a breaking change (kind 11) for a later release.
