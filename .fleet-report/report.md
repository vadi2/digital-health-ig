## What it does

Adds the extension `group-member-exclusion-reason` (a CodeableConcept, context `Group.member`), so a system can record why a member was taken out of a group, for example when a manager removes a patient from a temporary risk group in the PHR admin panel. The member stays in the group with `inactive = true` and a closed `period`. UZ Core Group gets an `exclusionReason` extension slice (0..1, MS). The en/ru/uz Group intros get a JSON example of an excluded member, and the three changelogs get an entry.

![shot-1](shot-1.png)
shot-1.png: the new `exclusionReason` slice on `Group.member` in the UZ Core Group profile, unbound CodeableConcept.

![shot-2](shot-2.png)
shot-2.png: the intro example of an excluded member: text only, no code.

![shot-3](shot-3.png)
shot-3.png: the new extension page.

Build: SUSHI 0 errors, 0 warnings. QA: 0 errors, 1 warning, 10370 hints. The warning is new compared with main (0 errors, 0 warnings):

- `StructureDefinition-group-member-exclusion-reason`: "The Implementation Guide contains no examples for this extension".

## Mechanical fixes applied

- Moved the new UZ Core Group changelog entry (en, ru, uz) from the top of *Changed* to its alphabetical place, as AGENTS.md requires.

## Feedback

- The build has a new QA warning, "The Implementation Guide contains no examples for this extension", for `group-member-exclusion-reason`. CI allows 0 warnings, so this blocks the merge. Add an example instance that uses it, such as a Group example with an excluded member (`inactive` true, `period.end` set, and a coded `exclusionReason`). The JSON in the intro pages doesn't count, because the IG build doesn't treat it as an example.

The extension's `valueCodeableConcept` has no binding at all. Yet the profile, intro and changelog say the reason is sent "as a code and text", and the only example carries text alone. Every other CodeableConcept extension in `Extensions.fsh` is bound to a ValueSet, and modelling guidelines §5.4 prescribes CodeSystem → ValueSet → binding. As it stands, each system will invent its own codes or send free text, and reasons can't be counted or filtered. Add a ValueSet of exclusion reasons, using SNOMED CT where a concept fits and local codes otherwise, with an explicit binding strength. Put a coded reason in the intro example too, or, if free text is really intended, say text-only and drop "code" from the wording.

The extension's title, description and `^short`, and the new `^short` on the Group slice, have no ru/uz translations: there is no `StructureDefinition-group-member-exclusion-reason.po` in `input/translations/{ru,uz}/`, and `StructureDefinition-uz-core-group.po` wasn't updated. The ru and uz pages will show them in English.

## Questions for the author

- Which reasons can a manager choose in the PHR admin panel when excluding a patient from a risk group (for example: diagnosis not confirmed, moved away, deceased, refused, duplicate)? Is it a fixed list or free text? The answer decides what the ValueSet holds and how strong its binding is.
