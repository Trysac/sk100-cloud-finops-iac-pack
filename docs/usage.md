# Usage

1. Run `sh skill/cloud-finops-iac-pack/scripts/detect.sh <dir>`.
2. Read the output: one line per file, `kind<TAB>relative path`, sorted by path.
3. Follow the flow in `skill/cloud-finops-iac-pack/SKILL.md`.

The script reads file names only. It never opens file contents and never calls a cloud API.

## Kinds

| kind | matches |
|------|---------|
| terraform | `*.tf` |
| bicep | `*.bicep` |
| helm-chart | `Chart.yaml` |
| helm-values | `values*.yaml` |
| runbook | `*runbook*.md` |
| cost-export | `*cost*.csv` |

Exit 0 on success, including an empty listing. Exit 2 when the argument is missing or is not a directory.
