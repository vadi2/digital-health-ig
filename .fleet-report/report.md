# Triage: uzinfocom-org/digital-health-ig PR 321 "General ServiceRequest Updated"

Bucket: **author**. Head: bc385c107cf1f582a0796b2f629214dd906f74ad. SUSHI on the PR head: 1 error. Main not merged; the conflicts need content decisions.

## What it does
Makes the UZ Core ServiceRequest short descriptions generic instead of lab-only. It also renames LabServiceCategoriesVS.fsh to ServiceRequestCategoriesVS.fsh, aligns category displays with SNOMED CT preferred terms, and adds a chest X-ray example. The branch was built from a stale copy, so it also carries unrelated reversions.

## Blocking for the author
- Unresolved merge conflict markers are committed at `input/fsh/UZCoreServiceRequest.fsh:66-69`, so SUSHI fails. The line between the markers narrows `supportingInfo` again (`only CodeableReference(UZCoreServiceRequest or UZCoreDiagnosticReport or UZCoreObservation or DocumentReference)`). That undoes the 0.11.0 widening to any resource, and the author has to decide whether it stays.
- The branch is far behind main (157 commits) and conflicts in 7 files:
  - main reworked ServiceRequest: `reason` icd10/snomed slices, `orderDetail`, `location`;
  - main added the `txmkCategory` slice to HealthcareService;
  - main added `439708006` "Home visit" to the category value set, which `NursingServiceRequests.fsh` uses under a required binding;
  - main changed ObservationDayCS and the VS title.

  Taking the PR side would silently undo main's work. The author needs to rebase and re-apply only the intended changes.
- Unrelated breaking or reverting changes need to go:
  - it deletes the released `ObservationDayCS.fsh`, which the changelog still links to;
  - it drops released `310422005` "Prevention/screening invitation" from the required-bound ServiceRequestCategoriesVS;
  - it rebinds HealthcareService `labCategory` to `service-request-categories-vs`, whose SNOMED CT codes cannot match the slice's fixed `LabCategoriesCS` system;
  - it reverts the 0.x changelog line to the old unlinked "UZ Core ServiceRequest Laboratory profile" text in en/ru/uz.

## Mechanical fixes
None. Every candidate fix (conflict markers, file restore, changelog revert) either needs a content decision or is overwritten by the required rebase.

## Other findings
- Relabelled national categories have no changelog entry: `165197003` "Diagnostic assessment" (ru was "Функциональные исследования") and `25179006` "Whole blood unit collection" (was "Donation"). Both English displays are valid SNOMED CT terms, but the domain question is whether "functional diagnostics" and "donation" are really these concepts.
- ignoreWarnings adds `Required supplement not found ... sr-sct-category-cs|2026.1.0` at the end of the file, away from the comment that explains it.
- The new example `example-servicerequest-chest-xray` has no `language`. Its codes are fine: `399208008` "Plain X-ray of chest" and `233604007` "Pneumonia" are active.
- `input/excel/` files are out of scope and not reviewed.
