## What it does

Adds 11 location types (`organ0001.00146`–`00156`) to the Location types CodeSystem, covering blood service departments (collection, processing, component storage and issue) and hospital departments (cardiology, burns, neurosurgery, oncohematology, neonatal pathology, cardiac and neuro intensive care, palliative care). Each has Uzbek, Russian and English names. It also adds the laboratory source units `fl` and `1` to the lab units CodeSystem, maps them to UCUM `fL` and `1` in the lab-units-to-UCUM ConceptMap, and adds changelog entries in all three languages. `organ0001.00145` only moved position in the FSH; its content is unchanged.

## Mechanical fixes applied

- The changelogs (en/ru/uz) now mention the new `1` unit and its UCUM mapping alongside `fl` (daba31e).

## Feedback

Ready for approving and merging.

SUSHI: 0 errors, 0 warnings. The IG Publisher could not finish in the review container: it was OOM-killed during the Jekyll step, so QA counts were not checked. Source review found no duplicate codes, no missing translations and nothing dangling. The FSH and the pre-generated JSON in `input/vocabulary/` agree (157 location codes, 115 lab units).

## Questions for the author

- `input/fsh/terminology/LabUnitsToUCUMCM.fsh` has a leftover comment, `// we need to check display too`, above the `1` mapping. Is something still unverified about the `1` unit, such as which results the lab system sends it with? If not, the comment can go.
- `fl` is mapped to `fL` with `related-to`, but the existing `fL` source code maps `equivalent`. Lowercase `fl` is the usual way to write femtolitre, so is `equivalent` right here too? If `related-to` is deliberate, a `comment` like the one on `f/l` would explain why.

![shot-1](shot-1.png)
*shot-1.png: the new location type codes with uz/ru/en names, and the two new lab-unit → UCUM mappings (rendered from source, since the IG build did not complete).*
