## What it does

Adds a UZ Core Schedule profile (`uz-core-schedule`) with Must Support on active, serviceCategory, specialty, name, actor, planningHorizon and comment, plus one example (`example-gp-schedule`), en/ru/uz intro and notes pages, and changelog entries. `specialty` is bound (preferred) to the existing Profession specializations ValueSet. `serviceCategory` is bound (preferred) to a new local "appointment service category" ValueSet. That code system exists only as a staging CSV in `input/excel/`.

Build: SUSHI gives 2 errors. The IG Publisher could not finish in this environment: it was OOM-killed at 9-12 GB. So this is a source-only review and the QA counts are unknown.

![shot-1](shot-1.png)
`shot-1.png`: the new FSH and the two SUSHI errors it causes.

## Mechanical fixes applied

None

## Feedback

- **AppointmentServiceCategoryCS / AppointmentServiceCategoryVS are never defined.** They exist only as `input/excel/.../AppointmentServiceCategoryCS.csv`, so SUSHI fails: line 15 has a binding to an unresolved `AppointmentServiceCategoryVS` and line 42 has an unresolved `appointment-service-category-cs` system in the example. This also breaks the `ValueSet-appointment-service-category-vs.html` links in all three changelogs, and the CodeSystem URL used in the intro JSON and in the Quick Start search doesn't exist. Add the CodeSystem (with uz/ru/en designations from the CSV) and the ValueSet in FSH, following the modelling guidelines' terminology section.
- **The example doesn't describe a real GP office schedule.** Its actors are `example-practitionerrole`, a gynecologist ("Vrach ginekolog", specialty Obstetrics and gynecology), and `example-location`, which is a whole psychiatric hospital ("Toshkent shahar 1-sonli shifoxona") rather than a room. Meanwhile `specialty` says General medical practice and `name` says "GP office". Point the actors at a GP practitioner role and a room Location (add them if needed), or describe the example as a gynecologist's schedule.

## Questions for the author

- Which system do the appointment service category codes (265-1869) come from, and are the numeric IDs stable? Some entries don't look like service categories: "MRT 1" looks like a specific machine or room, and "For pregnant women" is a patient group. Also, Consultation (270) sits under "Individual consultation" (1859). Is that hierarchy intended?
- The profile description and `planningHorizon` short refer to "UZ Core Slots", but this IG has no UZ Core Slot profile. Is one planned in a follow-up PR? If not, say "Slots".
