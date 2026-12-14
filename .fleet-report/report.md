## What it does

Adds a local CodeSystem `AuditEventDetailValueCS` and ValueSet `AuditEventDetailValueVS` with coded values for `AuditEvent.entity.detail`: authentication methods (username/password, SSO, certificate, MFA, API key) and authentication failure reasons (invalid token, invalid credentials, account locked, and so on). It also adds DICOM 110152/110153 to AuditParticipationRoleTypeVS, 110137 to AuditEventSubTypeVS, 110113 to AuditEventTypeVS, v3-ActReason PATADMIN to AuditPurposeOfUseVS, and object-role 11/13 to ObjectRoleVS, with ru/uz translations in the supplements and changelog entries in all three languages.

Build: SUSHI ran with 0 errors and 0 warnings. The IG Publisher build of the PR head (b4ed69e) passed with 0 QA errors and 0 warnings, the same as upstream main, so the PR adds no QA errors or warnings.

## Mechanical fixes applied

- Moved the Russian changelog entry "Добавлены [AuditEventDetailValueCS]…" after the "Для …" entries. AGENTS.md requires alphabetical order (Cyrillic "Дл" sorts before "До").

## Feedback

- **The new ValueSet is never used.** `AuditEventDetailValueVS` is not bound anywhere. `UZCoreAuditEvent` binds only `entity.detail.type`, not `entity.detail.value[x]`, and no example uses any of its codes. Bind it to `detail.valueCodeableConcept` and add an example, for example a failed login with `auth-failure-reason` = `invalid-credentials`. If you need separate method and failure-reason lists, split the ValueSet and use `^binding.additional`.

## Questions for the author

- One ValueSet now mixes authentication methods with failure reasons. A detail of type `auth-method` could therefore carry `account-locked`. Should these be two ValueSets, one for each `detail.type` code?
- `mfa` is listed as an alternative to `sso`, `username-password` and `certificate`, but MFA is usually combined with one of them. How should a system record an SSO login with a second factor: two `detail` entries, or is `mfa` meant to replace the primary method?

![The new CodeSystem page: codes with uz names, definitions, and the en/ru translations](shot-1.png)

![AuditEventDetailValueVS: its expansion of all 12 codes](shot-2.png)

![AuditParticipationRoleTypeVS with the new DICOM codes 110152 and 110153](shot-3.png)
