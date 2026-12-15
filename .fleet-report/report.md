# Triage: digital-health-ig PR 495, Define the actors PlanDefinition examples point to

Bucket: **mechanical**. Branch `fleet2/ig-pr495`, head before `48225d7`.

## What it does

Adds a PlanDefinition `actor` (`vaccinator`, `general-practitioner`, option type `practitioner` (Practitioner)) to the immunization and regional screening examples, so their `action.participant.actorId` points to a real actor. It also adds a changelog entry in en, ru and uz.

## Blocking for the author

None.

## Mechanical fixes

- `b81a9de` Merge upstream main. The ru/uz changelog conflicted, and git put the en entry into the released Version 0.14.0 section. All three entries now sit under In development > Changed (Изменено, O'zgartirildi). Both examples shipped in 0.15.0, so Changed is the right heading.
- `81325d3` The hand-written intro JSON on the UZ Core PlanDefinition page (en/ru/uz) copies the immunization example and had `actorId: "vaccinator"` with no `actor`. It now has the same `actor` block as the FSH, identical to SUSHI's output. JSON parses. Not run through the FHIR validator (no validator jar in this container).

## Other findings

- Not for this PR: the profile marks `action.participant.actorId` Must Support but leaves `PlanDefinition.actor` unflagged. Adding `* actor MS` tightens Must Support, so it belongs in its own PR with a changelog entry.
- SUSHI: 0 errors, 0 warnings before and after. pr-checks.sh clean. Both FSH reviewer agents found nothing blocking.
