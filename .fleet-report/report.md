# PR #540 - UZCoreResearchStudy

## What it does

Adds a UZ Core ResearchStudy profile for voluntary research groups that a manager creates in the PHR administration panel and patients join in the Patient Portal. It also adds a `progress-state` SearchParameter on `progressStatus.state`, examples (study, questionnaire, consent text as DocumentReference), intro/notes pages in en/ru/uz and changelog entries.

Build: SUSHI 0 errors / 0 warnings. The IG Publisher finished generation and validation but was OOM-killed by the container during the Jekyll step on every attempt (6-12 GB heaps), so no `qa.json` was produced; QA counts are unknown. Screenshots come from running Jekyll separately on the generated pages.

## Mechanical fixes applied

- The example ResearchStudy (and the JSON on the intro page in en/ru/uz) pinned the questionnaire as `example-research-questionnaire|1.0`, but the Questionnaire's version is `1.0.0`, so the canonical never resolved. Changed it to `|1.0.0` (SemVer, modelling guidelines §5.1).
- Moved the ru changelog entry into alphabetical order within "Добавлено", after Provenance (§5.7). It had been placed at the top.

## Feedback

- **`progress-state` search on a repeating `progressStatus` gives wrong results.** In R5, `progressStatus` is 0..* and is meant to keep the state history (`actual`, `period`). A study that was `recruiting` and is now `closed-to-accrual` still matches `progress-state=recruiting`, so the Patient Portal query on the notes page would show closed studies. Either constrain `progressStatus` to 0..1 (current state only) or document that only the current state is kept and how the portal tells it apart.
- **The patient-facing text in the example study has no Russian (or English) translation.** The Patient Portal shows `title` and `description` to patients, but the example has only Uzbek. The questionnaire in the same PR does carry `$translation-extension` translations, so add the same to the study's `title` and `description` to show implementers how to send them.

## Questions for the author

- Where is the patient's actual consent recorded? The DocumentReference holds only the consent text. Is there a Consent resource (with `sourceReference` to the text) or a ResearchSubject `consent`? The intro mentions ResearchSubject, but the PR does not profile or exemplify it.
- The questionnaire description says that an excluding answer makes the patient ineligible. Who evaluates that: the portal, or the server? Should it be expressed in FHIR (for example `recruitment.eligibility` or an `enableWhen`/answer rule), so other implementers apply the same rule?

## Screenshots

- `shot-1.png` - UZ Core ResearchStudy profile page: intro and Must Support summary.
- `shot-2.png` - Example voluntary research group (ResearchStudy) as rendered.
