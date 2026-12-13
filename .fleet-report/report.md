## What it does

Adds two new local CodeSystems: DMED physiotherapy service codes (560 codes) and DHP physiotherapy service codes (`proce-0002-*`, 333 codes). It also adds a ConceptMap that maps 553 DMED codes to DHP codes. All DHP codes go into `ProcedureCodeVS` and `ServiceRequestCodesVS`, which UZ Core Procedure, ServiceRequest and ActivityDefinition bind as `extensible`. Changelog entries are added in en/ru/uz.

## Earlier feedback

I couldn't get Vadim's earlier comments: the GitHub API refused unauthenticated requests from this environment (403), and I couldn't attach the upstream repo for API access. So I can't say which of his points are addressed, partly addressed or not. The commits since then ("Deduplicate DHP physiotherapy codes and update DMED mappings", "Refine and renumber DHP physiotherapy service codes") suggest deduplication and numbering came up. The review below covers the whole PR as it stands now.

## Mechanical fixes applied

None.

## Feedback

- **The PR brings 218 QA warnings, and CI allows 0.** Every one comes from `ConceptMap-dmed-physiotherapy-service-to-dhp-cm`. Several DMED codes map to the same DHP code as `equivalent` (for example, 6818, 7052, 21377, 22155 and 21079 all map to `proce-0002-00005`). Either merge the duplicate DMED entries, or use `source-is-narrower-than-target` where the DMED service really is narrower (shot-3).
- **It duplicates codes that already exist in this IG.** `PhysiotherapyProcedureCS` (`proce-0001-*`) is already in the same two ValueSets and already maps to SNOMED CT. Many new `proce-0002` codes are the same procedures under a new code, for example:
  - Galvanizatsiya: 00102 = `proce-0001-00023`
  - Darsonvalizatsiya: 00223 = `-00031`
  - Induktotermiya: 00261 = `-00035`
  - Fonoforez: 00272 = `-00068`
  - Magnitoterapiya: 00048 = `-00044`
  - Lazer terapiyasi: 00017 = `-00041`
  - Ozokerit bilan davolash: 00166 = `-00050`
  - Yorug'lik vannasi: 00033 = `-00056`

  Some concepts also have SNOMED CT codes the PR doesn't use, for example manual lymphatic drainage `229487007` and extracorporeal shock wave therapy `439794000`. Implementers now get two or three codes for the same procedure in an `extensible` binding.
- **Duplicates remain inside the DHP CodeSystem itself**, for example:
  - Magnitoterapiya / Magnetoterapiya / Magnit terapiya (00048, 00294, 00012)
  - Ultratovush terapiyasi (00029, 00031, 00010)
  - Marvarid vanna / Marvarid vannasi (00177, 00245)
  - Deksametazon bilan inhalatsiya / ingalyatsiya (00222, 00329)
  - Darsonvalizatsiya and "Darsonvalizatsiya (pullik)", which differ only in being paid (00223, 00248)
- **It adds codes that aren't physiotherapy into national procedure and ServiceRequest ValueSets.** Examples (shot-1, shot-2):
  - 24-hour urine electrophoresis (00038), which is a lab test
  - dermatoscopy (00224), Doppler (00333) and rheoencephalography (00076)
  - nail care and nail brace fitting (00219–00232)
  - cosmetic RF-lifting and "ULTRA FEMME" remodelling (00039–00041, 00116–00140)
  - consultations (00309, 00311)
  - "Maydalagich / Crusher" (00150)

  Many codes also carry billing details such as "1 session", "60 minutes", "1 zone" or "paid". This looks like a facility price list, not a terminology for coding procedures.

## Questions for the author

- The titles say "Temporary". Is the DHP catalog meant to replace `PhysiotherapyProcedureCS`, or to live alongside it as a billing or service catalog? If it is a service catalog, should it go into `ProcedureCodeVS` / `ServiceRequestCodesVS` at all, or should it be mapped to the existing `proce-0001` and SNOMED CT codes instead?
- Who owns the DMED catalog, and is the list stable? For example, why does DMED have five different codes for plain "Elektroforez"?

Screenshots:
- `shot-1.png`: DHP codes 00034–00047, with urine electrophoresis, cosmetic lifting and ULTRA FEMME alongside physiotherapy.
- `shot-2.png`: DHP codes 00215–00233, nail care, dermatoscopy and wire braces listed as physiotherapy.
- `shot-3.png`: QA summary, with 218 warnings on the new ConceptMap.
