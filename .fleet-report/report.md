# Triage: uzinfocom-org/digital-health-ig PR 539

Bucket: **author**. Head before: 6abb0c9. SUSHI errors before/after: 0/0.

## What it does
Adds a GroupMemberExclusionReason extension (CodeableConcept, context Group.member) and puts it on UZ Core Group as `member.extension[exclusionReason]` 0..1 MS, so a member taken out of a group keeps `inactive = true`, `period.end` and a reason. Updates the Group intro and changelog in en/ru/uz.

## Blocking for the author
- The extension value is an unbound CodeableConcept: the short says "a code and text" but no ValueSet or codes exist (guidelines 5.4). Which reasons does the PHR admin panel offer? Search SNOMED CT first, then bind with a deliberate strength before release; tightening later is a breaking change.
- Must Support on `exclusionReason` tightens UZ Core Group, already released in 0.15.0. Which systems send and receive this data? Otherwise drop MS.
- No example Instance uses the extension, and the intro JSON gives "Diagnosis not confirmed" for removal from a measles vaccination cohort. Add a coherent risk-group style member with a coded reason to an Instance and mirror it in the intro.

## Mechanical fixes
- e50fc54 merged upstream main; resolved additive changelog conflicts in en/ru/uz (kept main's Flag and MedicationKnowledge entries, Group entry inserted in sorted order).

## Other findings
- No standard HL7 or XIG extension covers a reason on Group.member (workflow-statusReason is DomainResource-only), so a custom extension is justified.
- Optional: an invariant tying the reason to `inactive = true` would enforce what the description states.
- Hand-written `^url` on the extension is redundant (SUSHI generates the same) but matches sibling extensions; not blocking.
