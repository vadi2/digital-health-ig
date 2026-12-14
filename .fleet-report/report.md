## What it does

Adds the UZ Core Slot profile, with intro and notes pages in en, ru and uz, a Schedule example and two Slot examples (free and booked), and changelog entries. It binds `status` (required) to HL7 slot status and `appointmentType` (preferred) to HL7 v2-0276, each through a new ru/uz supplement. It binds `specialty` to the existing profession specializations, and binds `serviceCategory` to a new local CodeSystem, AppointmentServiceCategoryCS, which has 30 codes.

Build: SUSHI ran with 0 errors and 0 warnings. The full IG Publisher build (6.0.0-snapshot1) reported 1 QA error and 3 warnings. **The PR introduces none of them.** All four come from the PR branch's older base (5eb5b97), and upstream main has already fixed each one. Main has 0 errors and 0 warnings, and merging main into the PR clears them:
- error: 12 scripts in the repository root (main has moved them to `scripts/`);
- warning: scripts in sub-folders (main suppresses this in `ignoreWarnings.txt`);
- 2 warnings: `Composition-example-medical-composition` has no en/ru narrative (main has changed UZCoreComposition).

The three hand-written JSON examples in the intro page also pass `validator_cli` against the profile with 0 errors.

## Mechanical fixes applied

None.

## Feedback

- **AppointmentServiceCategoryCS hierarchy is inconsistent.** `270` "Konsultatsiya" is a child of `1859` "Alohida konsultatsiya", which is the wrong way round. Coprology (`572`) and Cytology (`1814`) sit under "Xizmatlar" (Services) instead of under "Laboratoriya" (`1869`), while Urinalysis sits under Laboratoriya. `272` "MRT 1" (en "MRI") reads like one specific scanner or room, not a category. Some top-level codes also sort by a different axis than the service: "Homiladorlik xizmatlari" / "Беременным" groups by patient, and "Statsionar davolanish" by care setting. Parent and child codes also share one numeric scheme, which breaks the hierarchical CodeSystem rule in modelling guidelines §5.1. The codes look like internal IDs copied from one booking system, which would then become a national code system that is hard to fix once published.
- **Overlap with existing and standard codes.** "Sitologiya" and laboratory categories already exist in [LabCategoriesCS](CodeSystem-lab-categories-cs.html) / ServiceCategoriesVS (used by `HealthcareService.category`). A Slot's category should normally match the HealthcareService it books. Several concepts (consultation, MRI, ultrasound, CT, physiotherapy, massage, endoscopy) have SNOMED CT equivalents, and §5 asks for those before local codes. Please reuse or extend the existing service categories and use SNOMED CT where it fits, keeping local codes only for what is left.

## Questions for the author

- Where does the AppointmentServiceCategoryCS list come from? Is it the catalogue of one specific booking system (for example, the patient portal), and is it the complete list the DHP will use for slots?
- Should `Slot.serviceCategory` use the same categories as `HealthcareService.category`, so that a client can go from a HealthcareService to its free slots?

## Screenshots

- `shot-1.png`: the UZ Core Slot profile page: description, intro and Must Support summary.
- `shot-2.png`: the AppointmentServiceCategoryCS hierarchy as rendered. "Konsultatsiya" is under "Alohida konsultatsiya", and Koprologiya and Sitologiya are under Xizmatlar rather than Laboratoriya.
- `shot-3.png`: the booked follow-up Slot example.
