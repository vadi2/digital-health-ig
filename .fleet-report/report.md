## What it does

Adds the UZ Core Substance profile. It records a substance, or one unit or batch of a product, such as a food sample taken by a sanitary-epidemiological laboratory. The profile has a sanitary sample number identifier slice backed by a new NamingSystem and IdentifierDomainCS entry. It records the manufacturer and manufacturing date with the standard HL7 `medication-manufacturingBatch` extension. Status and category use the HL7 codes, with uz/ru supplements and ValueSets. There are an example, intro and notes pages in en/ru/uz, and changelog entries.

Build: SUSHI 0 errors, 0 warnings. The IG Publisher ran validation and rendered the pages, but each run was killed by the container's memory limit during the Jekyll step, so `qa.json` was never written. I then validated the PR's new and changed resources (profile, NamingSystem, IdentifierDomainCS, both supplements and ValueSets, the example) and the two hand-written JSON examples in the intro with the FHIR validator against the IG: 0 errors. The only warnings were dom-6 (no narrative, which the publisher generates) and one about multiple THO versions that my validator setup loaded.

## Mechanical fixes applied

- Moved the new `UZ Core Substance` changelog entry to its alphabetical place under *Added* in the en and uz changelogs (AGENTS.md changelog ordering rule). The ru entry was already in the right place.

## Feedback

- **Reference targets still point to base Substance.** `UZCoreSpecimen.subject`, `UZCoreAdverseEvent.suspectEntity.instance[x]` and `UZCoreSupplyDelivery.suppliedItem.item[x]` still allow `Reference(Substance)`. With a UZ Core Substance profile in place, modelling-guidelines §4 says they should be `Reference(UZCoreSubstance)`. The new intro page already says a Specimen "points to it in `subject`", but nothing checks that the target conforms. Narrowing these targets is technically a narrowing of released profiles. In practice it should not reject existing data, because UZCoreSubstance adds no mandatory elements. It still needs a changelog line, as in 0.6.0/0.11.0.

## Questions for the author

- Is the sanitary sample number (e.g. `247-1`) unique across the whole republic, or only within one laboratory or regional centre? If only per laboratory, two labs could send the same number, and the "same number updates the existing resource" rule in the NamingSystem would merge unrelated samples. The system would then need a per-laboratory scope, or the number would need the lab's prefix.

## Screenshots

- `shot-1.png`: the new UZ Core Substance profile page, with its description and intro.
- `shot-2.png`: the profile's differential table: sample number slice, `manufacturingBatch` extension, and status/category bindings.
- `shot-3.png`: the rendered yogurt (qatiq) food sample example.
