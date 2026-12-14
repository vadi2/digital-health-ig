## What it does

Adds a local `RegistryStatusCS` code system (`registered`, `deregistered`, `never-registered`, with uz/ru/en names) and a `RegistryStatusVS` value set over it, plus changelog entries in all three languages. Nothing else in the PR uses them.

Build: SUSHI ran with 0 errors and 0 warnings. The IG Publisher full build of the PR head d5ac8e9 reports 0 errors and 0 warnings in QA (10365 hints), the same as main, so the PR adds no QA errors or warnings. `check-concepts.py`, `check_terminology_titles.py`, `check_artifact_versions.py` and `lint-changelog-links.sh` also pass.

![shot-1.png](shot-1.png)
`shot-1.png`: the concepts table on the built Registry status CodeSystem page.

## Mechanical fixes applied

- Moved the new changelog entry to its alphabetical place under *Added* in the en, ru and uz changelogs, as AGENTS.md requires.

## Feedback

- **Dangling artifacts.** No profile, extension, operation or SearchParameter in UZ Core binds `registry-status-vs`, and the integrations guide does not use it either. Either add the binding in this PR or say in the description which element it is meant for. A value set nobody binds to leaves implementers guessing where these codes go.
- **Overlap with EpisodeOfCare.** The definitions are written in terms of registration episodes, which UZ Core already models as EpisodeOfCare. For dispensary observation, `EpisodeOfCare.status` (`active`/`finished`) with the dispensary registration number already says whether a patient is registered or deregistered. If this status is really a summary derived from those episodes, for example in an operation response, that needs to be stated and modelled. Otherwise there are two sources of truth for the same fact.
- **`never-registered` mixes two meanings.** Its definition also covers "or the identifier is not known". "Never registered" and "unknown" are different answers, and a receiver could wrongly conclude that a patient was never on the register.

## Questions for the author

- Which registry, or registries, is this for: the dispensary register, the cancer registry, or a general registry lookup? Which resource and element will carry the code: an Observation, an extension, or an operation output parameter?
- Is the status stored anywhere, or is it always computed from the patient's EpisodeOfCare records? If it is computed, could the consumer query EpisodeOfCare directly instead?
- When the registry does not know the patient's identifier, should that be a separate code (e.g. `unknown`) rather than `never-registered`?
