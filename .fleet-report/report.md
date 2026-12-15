# PR 534: UZCoreDocumentReference (triage)

## What it does
Adds a UZ Core DocumentReference profile for referencing a document and carrying its content, using a versioned research-consent text as the example. It also adds a document-reference-status supplement with ru/uz translations, a ValueSet, intro and notes pages in en/ru/uz, and changelog entries.

## Blocking for the author
- The intro says the patient's Consent points to the version of the consent text that was read, but this is not modelled:
  - No Consent example references the DocumentReference, and the element (policyText or sourceReference) is not named.
  - The versioning approach is open. Either relatesTo with code replaces (Replaces) becomes Must Support, so each version is its own resource, or the pages document a _history reference.
- A client cannot find the consent text by search. The profile has no type, category or identifier rules, but the Quick Start offers `?identifier=` and `?status=current`. Add a type or category code or an identifier system, or say that only reads by id are supported.
- Domain question: will other documents use this generic profile? If so, consider making subject, type, date and author Must Support now. Adding Must Support later would tighten a published profile.

## Mechanical fixes
- a0cbcdd: merged main. 0.15.0 was released, so the changelog entries moved to In development in en/ru/uz, at their sorted place.
- 80d206c: page JSON version "1" changed to "1.0.0" to match the FSH example.

## Other findings
- The FSH matches the modelling guidelines, and SUSHI reports 0 errors before and after.
- The supplement version 5.0.0 matches the R5 base. Its translations cover current (Current), superseded (Superseded) and entered-in-error (Entered in Error).
- Follow-up, not for this PR: five existing profiles and UZ Core Consent `sourceReference` still target base DocumentReference. Narrowing them is breaking-change kind 11, so it needs a release of notice.
