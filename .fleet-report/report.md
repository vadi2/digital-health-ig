## What it does

Adds a "Risk group" concept (`group-0001-00014`) to the [Group kind](https://dhp.uz/fhir/core/CodeSystem-group-kind-cs.html) code system, with four child concepts for environmental, occupational, product-related and infectious risk groups (`group-0001-00015`..`00018`). All five carry uz, ru and en names. `GroupKindVS` includes the whole code system, so the codes are immediately usable in `UZCoreGroup.code` (extensible). SNOMED CT has no concept for these population risk groups, so a local code is justified.

Build: SUSHI 0 errors, 0 warnings. The IG Publisher could not finish in this container (it ran out of memory at 6 GB and was killed at 12 GB), so the review is based on the source and SUSHI output only.

![Group kind code system with the new codes](shot-1.png)
`shot-1.png`: the Group kind concepts as SUSHI generates them, with the five new codes highlighted.

## Mechanical fixes applied

- Added the missing `In development` → Changed changelog entry in en, ru and uz, at its sorted position (AGENTS.md).

## Feedback

Ready for approving and merging.

## Questions for the author

- Which document defines these four risk group categories? For example, is it a sanitary-epidemiological regulation? Is the list complete, or could more categories be added later?
- Does "product-related risk" (`Mahsulotlar bilan bog‘liq`) mean food and consumer products? A clearer English name, such as "Food and consumer product risk group", would make that explicit. The uz name also uses a different apostrophe (`‘`) from the other codes (`'`).
