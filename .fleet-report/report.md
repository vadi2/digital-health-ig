# PR 524 triage: Describe how to take published codes out of use

Bucket: **author**

## What it does
Adds a "Taking codes out of use" section to the modelling guidelines (English and Russian, kept in sync). It says to retire or deprecate released codes with R5 concept properties instead of deleting them, and to write a ValueSet as JSON when it must exclude inactive codes.

## Blocking for the author
- The example gives real code `gencl-0001-00002` "Qabulxona tashxisi" (Diagnosis of the admission department) a new display, "Eskirgan tashxis turi", and names `gencl-0001-00003` "Asosiy tashxis" (Main diagnosis) as its replacement. That breaks the section's own rule against reusing a code for another meaning; use a placeholder code or keep the real display.
- The `compose.inactive = false` advice also makes a required binding fail stored data that holds the retired code, which contradicts "stored data can still be read". Say when to exclude inactive codes, mention FSH `exclude`, and call it a breaking change to the expansion.
- The test for *Breaking changes* ("a code systems already send") differs from breaking-change-history.md (valid against the last release tag stops being valid). The section also omits the deprecate-first step and the old-to-new changelog table from transition rules 4-5.

## Mechanical fixes
None.

## Other findings
- The ig-publisher CI failure is not caused by this PR, which changes only `modelling-guidelines*.md`, files the build does not read. The last push predates main's #525, which accepted the tx.fhir.org special code system errors. The merge with main is clean, so a CI re-run should be green.
- Verified with SUSHI: the FSH snippet compiles with 0 errors and yields the intended concept properties. SUSHI does drop `^compose.inactive`. A JSON ValueSet in `input/vocabulary/` binds by name from FSH. The R5 concept-property URIs and types are correct.
- Minor: the snippet does not declare `deprecationDate`; the `comment` value is in English in an Uzbek-default CodeSystem; no reason for inactivation is asked for.
