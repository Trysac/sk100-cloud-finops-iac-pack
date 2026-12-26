# sk100 cloud-finops-iac-pack

Cloud cost and infrastructure review bundle: savings plan, IaC cost impact, backup and DR runbook, Well-Architected IaC review and Helm chart review, one workflow.
This repo is the public, docs-only lite edition: a routing skill plus an inventory shell script. No cloud API is called.

## Skills in the bundle

| Id | Skill | Individual price |
|----|-------|------------------|
| sk079 | finops-savings-plan | USD 12 |
| sk080 | iac-cost-impact-review | USD 12 |
| sk081 | backup-dr-restore-runbook | USD 12 |
| sk082 | well-architected-iac-review | USD 12 |
| sk083 | helm-chart-review | USD 12 |

Bought separately: USD 60. Bundle: USD 49. The paid pack adds the critical-component exclusion in the integrated sample, a single prioritized report and cross-skill deduplication.

## Install

Copy `skill/cloud-finops-iac-pack/` into your agent skills folder. Nothing to build.

This skill is only a router: it decides which reviews apply and in what order, and holds none of their rules.
Install the skills it calls, each from its own repository:

- [finops-savings-plan](https://github.com/Trysac/sk079-finops-savings-plan)
- [iac-cost-impact-review](https://github.com/Trysac/sk080-iac-cost-impact-review)
- [backup-dr-restore-runbook](https://github.com/Trysac/sk081-backup-dr-restore-runbook)
- [well-architected-iac-review](https://github.com/Trysac/sk082-well-architected-iac-review)
- [helm-chart-review](https://github.com/Trysac/sk083-helm-chart-review)

## Usage

```
sh skill/cloud-finops-iac-pack/scripts/detect.sh <project-dir>
```

Example output:

```
terraform	main.tf
helm-chart	Chart.yaml
helm-values	values.yaml
runbook	runbook-dr.md
cost-export	cost-export.csv
```

Then follow the flow in `skill/cloud-finops-iac-pack/SKILL.md`.

## Exit codes

- 0 inventory done (an empty list is valid)
- 2 usage error or missing directory

`scripts/check.sh` exits 0 only when all fixtures, frontmatter and README size pass.

## Docs

- `docs/usage.md` how to run and read the output
- `docs/rules.md` routing rules
- `docs/process-log.md` development record
- `tests/fixtures/` three fixture folders

License: MIT.
