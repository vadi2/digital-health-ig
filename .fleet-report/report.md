# PR 540 triage: UZCoreResearchStudy

## What it does
Adds a UZ Core ResearchStudy profile for voluntary research groups that patients join in the Patient Portal, with examples (study, questionnaire, consent text DocumentReference), en/ru/uz intro and notes pages, and a `progress-state` token SearchParameter on `progressStatus.state`.

## Blocking for the author
- `progressStatus` is a 0..* timeline in R5, so `progress-state=recruiting` (Recruiting) also matches studies that were recruiting once and are now `closed-to-accrual` (Closed to Accrual): constrain to 0..1 current state, or filter the expression on `actual = true` and an open period.
- The SearchParameter description and notes page say R5 has no search parameter on this element; R5 has the composite `progress-status-state-actual` and siblings. Reword alongside the decision above.
- The consent text is called versioned but referenced without a version (the questionnaire is pinned `url|1.0.0`): how does the platform record which wording a patient agreed to?

## Mechanical fixes
- 2d3fc22 Merge upstream main; changelog conflicts resolved, ResearchStudy entry moved to In development / Added at its sorted place in en, ru, uz.
- 5c31072 `$research-study-status` alias added and used in the example instead of the inline URL.

## Other findings
- Non-blocking: `title` and `description` (patient-facing) have no translation extension slice, unlike UZ Core Questionnaire; the example is Uzbek only.
- Non-blocking: `example-research-questionnaire` is `Usage: #definition`, so it ships as a non-example active canonical (existing precedent in the repo).
- SUSHI: 0 errors before and after. CI was all green on the PR head.
