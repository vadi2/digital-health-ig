# PR #478 - UZ Core Substance and SubstanceDefinition

## What it does

Adds two new profiles, UZ Core Substance and UZ Core SubstanceDefinition, for substance samples (water, air, soil, food) taken for sanitary and epidemiological examination in LIS SES. It brings the LIS SES list of sample names as 908 national codes in a pre-generated `substance-names-cs`, 543 SNOMED CT concepts with an Uzbek/Russian supplement, a ConceptMap from national to SNOMED CT codes, three NamingSystems (sample number, lot number, reference list entry number), translated intro/notes pages, and changelog entries. It also points the `Substance`/`SubstanceDefinition` references in Specimen, SupplyDelivery, AdverseEvent, PlanDefinition and Observation at the new profiles.

## Earlier feedback

Vadim's reviews of 23 and 26 November:

- Location-type sample categories such as kindergarten and tables (0061, 0065-0067), and how LIS SES uses them: **addressed**. The list is now limited to water, air, soil and food (5857022).
- How "Other" (`Boshqalar`) is handled: **addressed**. Those entries were dropped along with the scope change.
- Categories 0053-0055 repeating the same 14 names, and duplicate Katyk and candied peel entries: **addressed**. There are no duplicate displays left in the CodeSystem.
- "Bed linen 2" Uzbek mismatch: **addressed**. It was removed with the scope change.
- SNOMED CT supplement should hold translations of the SNOMED concept, not LIS labels, and regenerate the JSON (vermouth, egg terms, equipment, plastics, soap, meat): **addressed**. The supplement FSH and `CodeSystem-substance-names-snomed-cs.json` match.
- `10.5.` numbering prefix on `sbnam-0068-00001`: **partly**. The FSH was fixed, but the pre-generated `CodeSystem-substance-names-cs.json` still had the prefix. It is fixed in this branch (see below).
- Distinct Uzbek names for soups and shurpa (`sbnam-0003-00011` and `-00012`): **addressed**.
- Corn flour local code should become SNOMED CT 229948002: **addressed**. 229948002 is in the ValueSet and supplement, and the local code is gone.
- SNOMED codes missing from tx.fhir.org were removed for now: informational, no action needed.

## Mechanical fixes applied

- Synced the pre-generated `input/vocabulary/CodeSystem-substance-names-cs.json` with its FSH source: removed the leftover `10.5.` prefix from the uz/ru/en names of `sbnam-0068-00001` (the guideline is that `input/vocabulary/` is generated from `input/manual-fsh/`).

## Feedback

- **Breaking change filed as "Changed".** `Specimen.subject`, `SupplyDelivery.suppliedItem.item[x]` and `AdverseEvent.suspectEntity.instance[x]` narrow from base `Substance` to `UZCoreSubstance`, and `PlanDefinition.subjectReference` narrows from `SubstanceDefinition` to `UZCoreSubstanceDefinition`. All of these were released in 0.14.0. `UZCoreSubstance` requires `instance = true` and `code.reference`, so a Specimen that pointed to a plain or non-instance Substance under 0.14.0 now fails validation. This is the same kind of change as 0.6.0/0.9.0/0.11.0 reference narrowing. Move the entry to a `#### Breaking changes` entry in en/ru/uz, or keep the base type alongside (`Substance or UZCoreSubstance`) if narrowing can wait a release.
- **Extensible binding on a repeating element.** `Substance.category` (0..*) is bound to `SubstanceSampleCategoryVS (extensible)` as a whole, which the modelling guidelines (§4, "Bindings of repeating elements") forbid. Every category would then be expected to come from the four SNOMED CT sample kinds. Use an open slice, as SubstanceDefinition already does for `classification[substanceCategory]`.

## Questions for the author

- Does LIS SES always pick a reference list entry when it records a sample? `UZCoreSubstance` makes `code.reference` (a SubstanceDefinition) mandatory, so a sample recorded only with a code, or with free text, cannot be sent.

## Screenshots

- `shot-1.png`: UZ Core Substance key elements: identifier slices, the fixed `instance`, and the bindings, including the whole-element `category` binding.
- `shot-2.png`: UZ Core SubstanceDefinition key elements, with the sliced `classification` and the `code`/`name` structure.
- `shot-3.png`: Substance name ValueSet: the national CodeSystem plus SNOMED CT concepts, with the supplement.

Build note: SUSHI 0 errors, 0 warnings. The IG Publisher completed validation and rendered every page, but in this container the publisher was killed for lack of memory during the Jekyll step, so `qa.json` with error and warning counts was not produced (`build.ok` is false and the QA counts are null in `status.json`).
