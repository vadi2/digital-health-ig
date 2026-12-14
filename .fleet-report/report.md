## What it does

Generalises UZ Core ServiceRequest from a laboratory-only profile to one for any requested service: it rewords the element shorts, adds a chest X-ray example, and adds `priority`/`category` to the existing example. It also updates the displays and ru/uz designations of several SNOMED CT categories in ServiceRequestCategoriesVS and its supplement, and adds the source Excel/CSV for ServiceRequest. Along the way it deletes ObservationDayCS, removes `310422005` from the category ValueSet, re-binds HealthcareService `labCategory`, and rewrites an older changelog entry.

Build (PR head bc385c1, full IG Publisher run): SUSHI 1 error (the conflict marker; SUSHI still writes resources), QA 1 error / 283 warnings, 3 broken links. Introduced by this PR: 3 broken links (`HTML_LINK_CHECK_FAILED`, errors in en/ru/uz `changelog.html`: `CodeSystem-observation-day-cs.html` cannot be resolved). The other error (scripts in the repo root) and the 283 warnings (ConceptMap equivalence, `HTML_SCRIPT_NOT_TRUSTED`, old dependency versions) come from the branch predating main's `ignoreWarnings.txt` updates; main has 0/0. They will go away with a rebase.

## Mechanical fixes applied

- Renamed the new example `UZCoreServiceRequest-Example02` to `example-servicerequest-chest-xray` with title `Example UZ Core ServiceRequest - Chest X-ray`, following the example naming convention (SUSHI result unchanged: only the pre-existing conflict-marker error).

## Feedback

- **Build broken:** `input/fsh/UZCoreServiceRequest.fsh:66` contains unresolved merge-conflict markers (`<<<<<<< HEAD` ... `>>>>>>> 73fd024`), so SUSHI fails. The branch also conflicts with current `main`, which has reworked this profile since (sliced `category`/`reason`, `orderDetail`, `location`), so it needs a rebase onto main.
- **Reverts released work without a breaking-change entry:** `310422005` "Prevention/screening invitation" is removed from ServiceRequestCategoriesVS, although it was added in 0.11.0 and the changelog still says it is included. ObservationDayCS is deleted even though the changelog in all three languages still links `CodeSystem-observation-day-cs.html`, which is now a broken link (3 `HTML_LINK_CHECK_FAILED` QA errors in this build).
- **Binding regression:** HealthcareService `category.coding[labCategory]` is re-bound from `service-categories-vs` back to `service-request-categories-vs`. This undoes a documented change (changelog: "now bound to service categories rather than to the laboratory-specific value set").
- **Published changelog rewritten incorrectly:** the released entry for UZ Core ServiceRequest (en/ru/uz) is rewritten to "UZ Core ServiceRequest Laboratory profile" and its link is dropped, but no such profile exists; the profile is still `uz-core-servicerequest`. The PR's own changes (category displays/designations, the new example) have no new changelog entry.
- **Category meaning changed for users:** the ru label of `165197003` changes from "Функциональные исследования" to "Диагностическая оценка", and "Screening and home visits"/"Donation" become "Screening procedure"/"Whole blood unit collection". Implementers who used these categories for functional diagnostics, patronage visits, or donation of other blood components will now see a different meaning; this needs a changelog note and confirmation that it is intended (see the questions below).
- **Example reason doesn't match its binding:** the chest X-ray example puts `reason` = SNOMED `233604007` Pneumonia, but `reason` is bound to ConditionCodeVS (ICD-10), so the reason should be ICD-10 (e.g. J18.9).

![shot-1](shot-1.png)
`shot-1.png` - The new chest X-ray example as built (renamed to `example-servicerequest-chest-xray`).

![shot-2](shot-2.png)
`shot-2.png` - ServiceRequestCategoriesVS as built: relabelled 165197003/20135006/25179006, and 310422005 no longer included.

![shot-3](shot-3.png)
`shot-3.png` - Changelog paragraph that links the deleted ObservationDayCS, now a broken link in all three languages.

## Questions for the author

- Is `165197003` meant to cover "функциональная диагностика" (ECG, spirometry, etc.) in Uzbek practice? If so, "Диагностическая оценка" may confuse registrars; which service groups should fall under it?
- Where should patronage/home visits be categorised now that `20135006` is just "Screening procedure"?
- Was dropping `310422005` (screening invitation) and ObservationDayCS intentional, or a side effect of an outdated branch?
