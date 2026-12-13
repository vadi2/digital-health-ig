## What it does

Adds three local codes to the screening and home visit CodeSystem (`screening-code-cs`): a referral to a RSNPMTSOIR (oncology) branch, a referral to a RSNPMTZMIR branch, and a screening invitation (`mserv-0007-00021..00023`). In the route CodeSystem (`route-codes-cs`) it adds two routes, "Mahalliy" (local) and "Tashqi" (external). It also renumbers the 8 existing route codes from `pharm-0001-0009/0011/0026/...` to `pharm-0001-0001..0008`, and removes the comments explaining why Intestinal and Parenteral are local codes.

Build: SUSHI ran with 0 errors and 0 warnings. The IG Publisher generated the HTML pages but ran out of memory (OutOfMemoryError) in its final step, so there is no `qa.json`/`qa.html` and QA errors were not counted. Nothing in the diff suggests the PR adds QA errors.

## Earlier feedback

Vadim's comments of 2026-10-09; no author commits since:

- Check the new local codes against SNOMED CT first (modelling guidelines, cf. #357): 310422005 for the screening invitation, 306140002 for the RSNPMTSOIR referral, possibly 306133003 for the RSNPMTZMIR referral. **Not addressed.**
- The referral code should name the type of service, with the branch carried in `ServiceRequest.performer`, not one code per centre. **Not addressed.**
- Does the RSNPMTZMIR referral cover obstetric/gynaecological care, children's care, or both? **Not answered.**
- The two new routes may be SNOMED CT 6064005 Topical route or 448598008 Cutaneous route; which medicines use them? **Not addressed.**
- The English designation of `mserv-0007-00022` is wrong: RSNPMTZMIR is the Maternal and Child Health centre, not "Hematology and Transfusion". **Not addressed** (still reads "Hematology and Transfusion").

## Mechanical fixes applied

None.

## Feedback

- **Breaking renumbering of released route codes, with no changelog entry.** The 8 route codes were released in 0.9.x (see the changelog) as `pharm-0001-0009`, `-0011`, `-0026`, `-0035`, `-0039`, `-0052`, `-0069`, `-0074`. The PR renumbers them to `-0001..-0008`, and reuses `pharm-0001-0009` with a different meaning: it was "Implantatsiya" and is now "Mahalliy". That silently changes the meaning of stored data. Keep the existing codes, give the new ones unused numbers, and keep the removed SNOMED CT explanation comments.
- **New local codes duplicate SNOMED CT.** The screening invitation, the per-centre referrals and the local/external routes have candidate SNOMED CT concepts (see the earlier feedback). Per the modelling guidelines, use those concepts, with Uzbek and Russian designations in the existing SNOMED supplement, rather than adding local codes.
- **Wrong English designation:** `mserv-0007-00022` names the Hematology and Transfusion centre, but RSNPMTZMIR is the Maternal and Child Health centre.

## Questions for the author

- Which medicines are given by the "Mahalliy" (local) and "Tashqi" (external) routes, and how do these routes differ from SNOMED CT Topical (6064005) and Cutaneous (448598008)?
- Does the RSNPMTZMIR referral cover obstetric/gynaecological care, children's care, or both?

![Route codes after the PR](shot-1.png)
*shot-1.png: route CodeSystem after the PR, with existing codes renumbered and `pharm-0001-0009` reused for "Mahalliy".*

![Screening codes after the PR](shot-2.png)
*shot-2.png: screening CodeSystem with the three new `mserv-0007-0002x` codes.*
