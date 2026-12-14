## What it does

Adds a UZ Core Schedule profile (`uz-core-schedule`) with Must Support on active, serviceCategory, specialty, name, actor, planningHorizon and comment, plus one example (`example-gp-schedule`), en/ru/uz intro and notes pages, and changelog entries. `specialty` is bound (preferred) to the existing Profession specializations ValueSet. `serviceCategory` is bound (preferred) to a new local "appointment service category" ValueSet. That code system exists only as a staging CSV in `input/excel/`.

Build: SUSHI reports 2 errors. The IG Publisher completed with QA 3 errors / 31663 warnings / 10178 hints and 3 broken links. Because SUSHI dropped the unresolved binding and code, the built profile still shows the base `serviceCategory` binding (ServiceCategory, example), and the example has no `serviceCategory`.

QA issues this PR introduces (upstream main @4812994 has 0 errors and 0 warnings):
- 3 errors: the changelog link `ValueSet-appointment-service-category-vs.html` cannot be resolved, once each in en, ru and uz.

The 31663 warnings are not from this PR. 31662 are "script did not come from a trusted template" warnings and 1 is the `expansions.xml` entity-size warning; both are ci-build-only checks. Main already turns these off with `no-cibuild-issues` (#528), which the PR branch predates. They go away once the PR is updated from main.

![shot-1](shot-1.png)
`shot-1.png`: the profile's key elements and bindings. `serviceCategory` falls back to the base example binding because the local ValueSet doesn't exist.

![shot-2](shot-2.png)
`shot-2.png`: the GP-office example. Its actors are a gynecologist and a whole hospital.

![shot-3](shot-3.png)
`shot-3.png`: the changelog entry whose "Appointment service category" link is broken (QA error).

## Mechanical fixes applied

None

## Feedback

- **AppointmentServiceCategoryCS / AppointmentServiceCategoryVS are never defined.** They exist only as `input/excel/.../AppointmentServiceCategoryCS.csv`, so SUSHI fails: line 15 has a binding to an unresolved `AppointmentServiceCategoryVS` and line 42 has an unresolved `appointment-service-category-cs` system in the example. This also breaks the `ValueSet-appointment-service-category-vs.html` links in all three changelogs (3 QA errors), and the CodeSystem URL used in the intro JSON and in the Quick Start search doesn't exist. Add the CodeSystem (with uz/ru/en designations from the CSV) and the ValueSet in FSH, following the modelling guidelines' terminology section.
- **The example doesn't describe a real GP office schedule.** Its actors are `example-practitionerrole`, a gynecologist ("Vrach ginekolog", specialty Obstetrics and gynecology), and `example-location`, which is a whole psychiatric hospital ("Toshkent shahar 1-sonli shifoxona") rather than a room. Meanwhile `specialty` says General medical practice and `name` says "GP office". Point the actors at a GP practitioner role and a room Location (add them if needed), or describe the example as a gynecologist's schedule.

## Questions for the author

- Which system do the appointment service category codes (265-1869) come from, and are the numeric IDs stable? Some entries don't look like service categories: "MRT 1" looks like a specific machine or room, and "For pregnant women" is a patient group. Also, Consultation (270) sits under "Individual consultation" (1859). Is that hierarchy intended?
- The profile description and `planningHorizon` short refer to "UZ Core Slots", but this IG has no UZ Core Slot profile. Is one planned in a follow-up PR? If not, say "Slots".
