# Process log

## Time

Build on 2026-12-04, single pass, local time before the 16:00 cut-off. Minutes per step not recorded separately.

## Tokens

<!-- tokens: filled by orchestrator -->

## Errors, causes and fixes

| step | error | cause | fix |
|------|-------|-------|-----|
| pack acceptance, check 5 | missing packs/sk100/listing.md | listing placed inside the pack folder; accept.py expects it one level up, as sk096 does | moved listing.md to sk-agensi-packs/sk100/ |
| pack acceptance, check 5 | missing SKILL.md at pack root | first run passed the packs path as sk-agensi-packs/sk100 instead of the packs root | reran with sk-agensi-packs as packs root |
| pro skill name | name cloud-finops-iac-pro in first draft | name must equal repo slug for check 5 | renamed to cloud-finops-iac-pack |
| spec | price text says both USD 49 and "cuesta 29" | typo in spec, one sentence | used USD 49 (heading, sale text, listing) and flagged to the user |

## Decisions

- Public repo is docs-only lite: detection by file name only, no content parsing, no cloud API.
- Component pro packs vendored unchanged; vendor/manifest.md records short SHAs of the public component repositories (sk079 24d7cfd, sk080 1ac7055, sk081 504e28b, sk082 bde1d1e, sk083 2d15cc5), read from read-only scratch clones.
- Integrated sample is inert: names, figures and runbook marks are illustrative. Two components marked critical are excluded from savings.
- Pro orchestrator has no scripts of its own; the vendored component scripts are the only executable code.

## Verification

- `sh scripts/check.sh` in the repo: `ALL CHECKS PASSED` (fixtures terraform-plain, helm-and-runbook, empty; bad input exit 2; frontmatter; README 54 lines).
- `sh -n skill/cloud-finops-iac-pack/scripts/detect.sh`: syntax ok.
- `python _tools/accept.py sk100-cloud-finops-iac-pack sk-agensi-packs`: checks 2–5 PASS (u029 skill-linter, package scan, README and docs, pro package with listing.md).
- Vendored file count: 54 in source folders, 54 in vendor/ (copied with cp -r, no edits).
