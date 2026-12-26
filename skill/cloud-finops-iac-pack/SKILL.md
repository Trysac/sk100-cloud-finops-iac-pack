---
name: cloud-finops-iac-pack
description: "Orchestrates a cloud cost and infrastructure review: savings plan, IaC cost impact, backup and DR runbook, Well-Architected IaC review and Helm chart review. Use when the user asks for an integral review of cloud spend and infrastructure-as-code together."
metadata:
  version: "1.0.0"
---

# Cloud FinOps + IaC Pack (lite orchestrator)

Routes an end-to-end review of cloud spend and infrastructure code to five component skills and merges their findings into one report. This lite file holds only the routing and the flow; the review rules live in the component skills.

## When to use

- The user asks for a combined review of cloud cost, Terraform or Bicep, Helm charts and recovery.
- The request mentions several areas at once: savings, IaC change impact, backups, architecture, charts.

## When NOT to use

- Only one concern: call finops-savings-plan, iac-cost-impact-review or helm-chart-review directly.
- LLM spend: use llm-finops.
- Secrets in IaC: use iac-secrets-review.
- Plan delete and replace risks: use terraform-plan-review.
- Applying changes in the cloud: every route is offline and file-based.

## Component skills (by name)

| Id | Skill | Area |
|----|-------|------|
| sk079 | finops-savings-plan | commitments and savings options (base step) |
| sk080 | iac-cost-impact-review | cost delta of IaC changes |
| sk081 | backup-dr-restore-runbook | backup, restore and DR runbook (criticality source) |
| sk082 | well-architected-iac-review | architecture review of IaC against pillars |
| sk083 | helm-chart-review | Helm chart values and templates |

## Flow

1. Inventory: run `sh scripts/detect.sh <dir>` to list Terraform, Bicep, Helm, runbook and cost-export files. Decide which steps apply from the kinds listed.
2. Run sk081 on the runbook first. Mark every component it declares critical; these are excluded from savings recommendations.
3. Run sk079 on the cost export, skipping components marked critical in step 2.
4. Run sk080 on IaC changes, using the cost baseline from step 3.
5. Run sk082 and sk083 on IaC and chart files.
6. Merge findings into one report with these headings: top risks, savings table with source file, cost delta of the change, architecture and chart findings, skipped steps. Record any skipped step and the reason.

## Rules

- Never recommend a saving on a component the runbook marks critical.
- No cost figure without its source file.
- Inline sample data only; never reproduce real account identifiers.
