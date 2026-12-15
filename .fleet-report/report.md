# PR 478: Uz core substance and substance definiton

## What it does
Adds UZ Core Substance (a sampled portion of water, air, soil or food for sanitary-epidemiological examination) and UZ Core SubstanceDefinition (an LIS SES reference list entry). It brings 908 national substance name codes, a SNOMED CT supplement for 543 concepts, a name-to-SNOMED ConceptMap and three NamingSystems. It also retargets Substance references in other profiles to the new profiles.

## Blocking for the author
- Breaking change filed under Changed: Specimen.subject, AdverseEvent.suspectEntity.instance, SupplyDelivery.suppliedItem.item and PlanDefinition subject allowed base Substance/SubstanceDefinition in 0.15.0. They now accept only the new profiles, which are scoped to SES samples (`instance = true`, `code.reference 1..1`). That shuts out suspect chemicals, reagents and drug substances. Keep the base targets alongside, or widen the profiles and announce a Breaking change in en/ru/uz.
- Lot identifier system `sid/prd/uz/substance-lot` is shared by all manufacturers, but its NamingSystem says lot numbers are unique only per manufacturer. That breaks guideline 2.8 (scope the system by issuer).
- UZ Core Substance carries the sample number and amount taken, which UZ Core Specimen already models (identifier, collection.quantity). Decide which resource owns them, and whether every sender can supply a SubstanceDefinition (`code.reference 1..1`).

## Mechanical fixes
- 396d390 merge upstream main: Namingsystems.fsh and IdentifierDomainCS.fsh were additive on both sides. The PR's changelog entries had landed inside released 0.14.0 and are moved under In development (en/ru/uz).
- 354895e sbnam-0004-00019 and sbnam-0004-00020 (meat- and fish-based complementary foods): Uzbek displays said only "Go'sht" (Meat) and "Baliq" (Fish), and the Russian names were cut off. Now worded like sbnam-0004-00021, in the FSH and the pre-generated JSON.

## Other findings
- Substance.category (0..*) binds the 4-code SNOMED value set on the whole element, replacing base substance-category (kinds 15/16): use an open slice, as SubstanceDefinition.classification does. SubstanceDefinition.code.code is bound on every repetition.
- Sample categories 0031 to 0047 name places, not substances, e.g. sbnam-0041-00001 "Ofis / Ma'muriy xona" (Office / administrative room), mapped to 15158005 Air.
- 227553009 Seasoning and 24515005 Spice share the Uzbek name "Ziravor".
- Observation.subject now accepts UZ Core Substance; no changelog entry says so.
- CI reported no checks, so the PR has not had a publisher run. SUSHI: 0 errors before and after. All 545 SNOMED CT codes are active (International Edition) and resolve on tx.fhir.org. No overlap with other SNOMED supplements.
