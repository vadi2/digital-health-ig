UZ Core CareTeam records who participates in a patient's care and when. A [CarePlan](StructureDefinition-uz-core-careplan.html), [Encounter](StructureDefinition-uz-core-encounter.html) or [EpisodeOfCare](StructureDefinition-uz-core-episodeofcare.html) can reference the team. The patient is identified by `subject`.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](must-support.html)). Not all of them are required, but your system must populate each Must Support element when it has the data, and process it on receipt. The [formal views](#profile) give the exact cardinalities, types and terminology bindings.

#### Each UZ Core CareTeam Must Have

Every team has a `status` and a [patient](StructureDefinition-uz-core-patient.html) as its `subject`. Each listed participant has a `member` reference to a [Practitioner](StructureDefinition-uz-core-practitioner.html), [PractitionerRole](StructureDefinition-uz-core-practitioner-role.html) or [Organization](StructureDefinition-uz-core-organization.html) and a `coveragePeriod` with a `start`.

#### Each UZ Core CareTeam Must Support

- the team status (proposed / active / suspended / inactive / entered-in-error);
- the patient in `subject`;
- each participant, with its `member` (a Practitioner, PractitionerRole or Organization);
- each participant's period of participation in `coveragePeriod`: the `start`, and the `end` when it is known.

### Participation on a given date {#participation}

A listed member is active when the team status is `active` and the date falls within the member's `coveragePeriod`. Use the inclusive boundaries of a [FHIR Period](https://hl7.org/fhir/R5/datatypes-definitions.html#Period). With no `end`, participation continues from `start` while the team is active. When participation ends or the team is closed, this basis for access ends. Other access rules still apply.

### Example {#careteam-example}

The [patient care team example](CareTeam-example-careteam-membership.html) is active on 1 December 2026. Its practitioner role participates from 20 November with no end date and its organization participates from 1 November to 31 December. The other practitioner's participation ended on 15 November.

See [Quick Start](#quick-start) for reading and searching for care teams.
