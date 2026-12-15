## What it does

Switches the IG from fhir2.base.template to the new uz.dhp.template (vadi2/dhp-ig-template) and deletes the DHP theme, search, copy, architecture diagram and LHC-Forms files that were vendored in input/images and input/includes, since the template now ships them. CI gets -trust-template uz.dhp.template, and forms.md passes the IG file name to forms-renderer.js and adds per-questionnaire anchors.

## Blocking for the author

None

## Mechanical fixes

- f25142e: merged main and resolved the en/ru/uz changelog.md conflict (main's Added entry for Registry status, then the PR's Documentation entry, both under In development).

## Other findings

- Checked the template build (uz.dhp.template 0.1.1 from build.fhir.org, branch main): it ships every deleted file plus questionnaire-anchors.html and the data-ig aware forms-renderer.js, so nothing left in input/ (components.md, search.md, forms.md, menu.xml) points at a missing file.
- release.yml still builds against uz.dhp.template#current, a CI build of a personal-account repo, so a release picks up whatever the template's main is at that moment. Same pattern as the old fhir2.base.template#current; worth pinning a template version before a release if reproducibility matters.
- No FSH or sushi-config.yaml changes, so the FSH reviewer agents had nothing to review; pr-checks.sh was clean on all 13 checks.
- GitHub reported MERGEABLE, but upstream main now conflicts in the changelog; the PR itself needs the same merge before it can land.
