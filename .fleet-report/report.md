# Triage: uzinfocom-org/digital-health-ig PR 499 "Uz core schedule" (Gulhayo05)

Bucket: **author**. head_before 488b43a. SUSHI: 2 errors before, 2 after (both from the missing terminology below). CI was red on versions, lint-links, sushi and ig-publisher.

## What it does

Adds a UZ Core Schedule profile with Must Support elements (active, serviceCategory, specialty, name, actor, planningHorizon, comment), one general practitioner's office example, and intro, notes and changelog pages in en/ru/uz.

## Blocking for the author

- `serviceCategory` binds `AppointmentServiceCategoryVS`, and the example uses `appointment-service-category-cs#270` "Konsultatsiya" (Consultation). Neither artifact exists in FSH, only in the Excel/CSV upload. This is both SUSHI errors and the red CI, and it also breaks the changelog link. To fix it, add the CodeSystem and ValueSet after checking the HL7 service-category set and SNOMED CT, and settle the code format, or bind to an existing value set.
- The example does not hold together. The GP office schedule (specialty 408443003 "Umumiy tibbiy amaliyot", General medical practice) points to `example-practitionerrole`, a gynaecologist (2212.14 "Vrach ginekolog", Gynaecologist), and to `example-location`, a psychiatric hospital rather than a room.
- The Description and the `planningHorizon` short text say "UZ Core Slots", but no UZ Core Slot profile exists. Either say a Slot profile is planned, or write "Slots".

## Mechanical fixes

- 50faf20 merged main; resolved the en/ru/uz changelog conflicts (0.15.0 shipped) and moved the Schedule entry to In development / Added in sorted order.
- e5c9418 changed the CapabilityStatement anchor in the en/ru/uz notes pages from `#Schedule1-35` to `#Schedule1-57`.

## Other findings

- Both bindings are `preferred`. UZ Core PractitionerRole binds the same `profession-specialization-vs` as required, so consider extensible for `Schedule.specialty`.
- The actor targets, naming, translations (machine-translation banner present), Quick Start search parameters and changelog ordering are fine. SNOMED CT 408443003 (General medical practice) is active. The profile is new, so nothing here is a breaking change.
