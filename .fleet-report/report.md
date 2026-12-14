## What it does

Adds a new UZ Core ResearchSubject profile that records a patient's participation in a research study, such as a voluntary research group the patient joins in the Patient Portal after giving consent and answering a questionnaire. `progress.subjectState` is bound (required) to a new value set over the HL7 `research-subject-state` code system, with a supplement that adds ru/uz translations. The PR also adds three ResearchSubject examples (on-study, ineligible, off-study), a research-consent example on UZ Core Consent, intro/notes pages in three languages and changelog entries.

Build: SUSHI has 0 errors and 0 warnings. The IG Publisher build completes with 12 QA errors and 0 warnings; main has 0 errors and 0 warnings, so all 12 errors are new. Every one of them comes from the missing ResearchStudy:
- `Reference_REF_CantResolve` on `ResearchSubject.study` in each of the three ResearchSubject examples (3 errors).
- "Hyperlink 'ResearchStudy/example-voluntary-research-study' … does not resolve" in the narrative of each of the three examples (9 errors).

## Mechanical fixes applied

- Moved the ru changelog entry for UZ Core ResearchSubject to the top of *Добавлено*: the guidelines put Latin entries before Cyrillic ones.

## Feedback

- All three ResearchSubject examples, and the JSON in the intro page, reference `ResearchStudy/example-voluntary-research-study`, which does not exist in the IG. This produces all 12 QA errors the PR adds, so the build fails CI, and the `study` link on every example page is broken. Add a ResearchStudy example for the voluntary research group, or point the examples at one that exists.
- `example-research-consent` is described as consent to research participation, but nothing in the resource says that. It has no provision purpose (for example `v3-ActReason#HRESCH`), no category, no regulatory basis and no link to the study. Read on its own, it is a blanket "permit" consent, so systems cannot tell it is consent to research.

## Questions for the author

- When the patient leaves the group, the off-study example replaces the on-study `progress` entry instead of adding a new one, so the record loses the history of states. Should `progress` keep one entry per state change (on-study, then off-study) the way R5 intends?
- The off-study example dates the patient's leaving to 2027-03-01, which is still in the future. Is that intended?

![shot-1](shot-1.png)
`shot-1.png`: the new UZ Core ResearchSubject profile page with its description and intro.

![shot-2](shot-2.png)
`shot-2.png`: the research subject state supplement that adds ru/uz translations.

![shot-3](shot-3.png)
`shot-3.png`: the on-study ResearchSubject example. Its study reference points to a ResearchStudy that does not exist.
