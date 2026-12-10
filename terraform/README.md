# Terraform lab code

Status: **Draft. Nothing here has been deployed.**

**Warning:** this code contains resources that are weak on purpose, so that they can be scanned, fixed and re-tested. Do not apply it to any account that holds real data or that you do not own. It is designed to run only in the lab account, under the build role proposed in ADR-002.

| File | Purpose |
|---|---|
| `versions.tf` | Terraform and AWS provider version constraints |
| `providers.tf` | Region and default tags |
| `iam.tf` | An IAM role with a deliberately over-broad policy (the "before" state for threat T2) |

## Rules
- State files and downloaded plug-ins are never committed (see `.gitignore`).
- Static checks with Checkov run before anything is deployed.
- Every intentional weakness is listed in `docs/findings-and-remediation.md`, which will be written in a later step.