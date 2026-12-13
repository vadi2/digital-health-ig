## What it does

Adds a new UZ Core DocumentReference profile for documents whose content is carried in the resource. The first use case is the versioned text of the consent to join a voluntary research group, which a patient reads in the Patient Portal. The PR also adds a status ValueSet over the full R5 `document-reference-status` codes, an RU/UZ translation supplement for those codes, a consent-text example, intro and notes pages in en/ru/uz, and changelog entries.

Build: SUSHI ran with 0 errors and 0 warnings. The IG Publisher validated everything, but the container ran out of memory during its Jekyll step, so no `qa.json` was written. Pages were then rendered with Jekyll on its own. The validator CLI found 0 errors in the new example, the CodeSystem, the ValueSet and both intro JSON examples; the only warning is dom-6 (no narrative).

## Mechanical fixes applied

None.

## Feedback

- **The new profile isn't used as a reference target.** The intro says the patient's UZ Core Consent points to the version they read. But `UZCoreConsent.sourceReference` still allows any base `DocumentReference`, and so do `UZCoreProvenance.target`, `UZCoreObservation.derivedFrom`, `UZCoreDeviceRequest.supportingInfo`, `UZCoreSupplyRequest.reason` and `UZCoreProcedure.reason`. Under modelling guidelines §4 ("Reference target profiles"), these should use `Reference(UZCoreDocumentReference)` now that a national profile exists. At minimum, Consent should point to the new profile and its example should do so.

## Questions for the author

- The Quick Start offers search by `identifier`, but neither the profile nor the example has one. Does the PHR administration panel give each consent text a business identifier the Portal can search by? If so, should `identifier` be Must Support, with an identifier system?
- The example uses `version = "1.0.0"`, while the intro and Quick Start JSON use `"1"`. Which format does the system actually assign?

## Screenshots

- `shot-1.png`: UZ Core DocumentReference profile page, intro and Must Support summary
- `shot-2.png`: Key elements table and terminology bindings
- `shot-3.png`: Document reference status supplement with the RU/UZ displays
