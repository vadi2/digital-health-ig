## What it does

Adds seven codes to `DiagnosisTypeCS` (forensic diagnosis, collapse, aspiration, shock, multiple organ failure, cardiac arrhythmia, bleeding) for ambulance use. It also adds six `emer6-0001-*` codes to `EncounterTypeAmbulanceCS` (severe condition, accident, chronic disease, sudden illness, pregnancy/childbirth pathology, feldsher examination). Both CodeSystems sit behind required bindings: the `diagnosis-type` extension on Condition, and `Encounter.type[nationalType]` through `EncounterTypeVS`.

Build: SUSHI 0 errors / 0 warnings; IG Publisher 0 QA errors / 0 warnings (10360 hints). The PR adds no new QA errors or warnings compared with main @4812994.

![DiagnosisTypeCS](shot-1.png)
*shot-1.png: built `diagnosis-type-cs` page. The new `genc1-0001-00012` sits next to the existing `gencl-0001-00012` with the same display.*

![EncounterTypeAmbulanceCS](shot-2.png)
*shot-2.png: built `encounter-type-ambulance-cs` page. The new `emer6-0001-*` codes sit next to the existing `emer5-0006-*` encounter types.*

## Mechanical fixes applied

None.

## Feedback

- **Duplicate and mistyped code:** `genc1-0001-00012` "Sud-tibbiy tashxis / Forensic medical diagnosis" already exists as `gencl-0001-00012`, released in 0.14.0. All new codes also use the prefix `genc1` (digit one) instead of `gencl` (letter L). If the prefix is corrected, `00013` collides with the existing `gencl-0001-00013` "Diagnosis of a combined disease". Drop the duplicate and fix the numbering.
- **Clinical findings added as diagnosis types:** collapse, aspiration, shock, multiple organ failure, cardiac arrhythmia and bleeding are diagnoses, not *types* of diagnosis. The other codes in `DiagnosisTypeCS` describe the role a diagnosis plays (main, referring, final, and so on). These six belong in `Condition.code`, and SNOMED CT already covers them (e.g. 27942005 Shock, 57653000 Multiple organ failure, 698247007 Cardiac arrhythmia, 131148009 Bleeding). Local codes for them go against modelling-guidelines §5.
- **Ambulance codes may be in the wrong CodeSystem:** the six `emer6-0001-*` codes come from a different classifier from the existing `emer5-0006-*` encounter types. Read as encounter types, they look more like call reasons or patient-condition categories. `EncounterTypeVS` includes the whole CodeSystem, so they become allowed values for a required `Encounter.type`. Some, like "Chronic disease" and "Accident", may duplicate SNOMED CT or the existing `EncounterReasonUseAmbulanceCS` (call reasons).

## Questions for the author

- In the ambulance information system, what is the `emer6-0001` classifier used for: the type of call, the reason for the call, or the patient's condition on arrival? The answer decides whether these codes belong in encounter type, `Encounter.reason`, or somewhere else.
- In ambulance records, where are "Kollaps", "Shok", "Qon ketishi" and the others selected? Are they a list of complications/diagnoses (then `Condition.code` with SNOMED CT), or really a diagnosis category?
