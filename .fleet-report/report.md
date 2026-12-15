# Triage: digital-health-ig PR 554, DHP-3567 Add UZ Core CareTeam profile

Bucket: **author**. Head before: fee492d. Main merged (changelog conflicts only). SUSHI 0 errors before and after.

## What it does

Adds a UZ Core CareTeam profile (`uz-core-careteam`) that requires a patient subject and, for every participant, a member and a participation period with a start date, plus one example and intro/notes pages in en/ru/uz. The intro defines when a member counts as active, framed as a basis for access.

## Blocking for the author

- `participant.member` drops Patient, RelatedPerson and CareTeam and `subject` drops Group, so a generic `uz-core-careteam` is fitted to one access-control use case (breaking-change kinds 1 and 14). Do patients, family caregivers and non-patient teams need to fit?
- `coverage[x]` 1..1 Period-only with `coveragePeriod.start` 1..1 on every participant (kind 10): which senders have start dates today? `participant.role` is not Must Support, has no binding and is not in the example.
- Ten released profiles still reference base `CareTeam` (and CarePlan/Encounter `careTeam` are unconstrained) although the intro says they reference this team. Retargeting is breaking (kind 11): retarget now with a Breaking changes entry, or announce it a release ahead.

## Mechanical fixes

- c07cd9c Merge upstream main; changelog conflicts in en/ru/uz resolved by keeping both entries
- e19c8ee Sort In development changelog entries alphabetically (en, uz)
- 45c6dae Target UZCoreOrganization/UZCoreCondition in `participant.onBehalfOf`, `managingOrganization` and `reason` (guideline 4)
- 30581c9 Turn the intro's Must Support prose into a list in en/ru/uz (guideline 5.7)

## Other findings

- `status` has no ru/uz translated binding, unlike siblings; needs a care-team-status supplement and value set.
- Guideline 5.7: intro lacks "Building the JSON, step by step"; notes lack create, update with `If-Match` and Related.
- The participation rule ignores `CareTeam.period` and names no access policy; the domain owner should confirm it belongs in UZ Core.
- No `^experimental` / `^status` metadata (49 of 53 profiles set both; not a guideline rule).
