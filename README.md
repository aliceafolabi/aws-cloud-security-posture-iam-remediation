# AWS Cloud Security Posture and IAM Remediation Lab

> **Status: in progress.** This repository is being built phase by phase. It is a learning lab, not a production deployment. Items below are marked as tested, configured, or planned, and nothing is claimed beyond that.

## Summary

A hands-on project to identify, prioritise, remediate and validate cloud security weaknesses in a single AWS account, with before-and-after evidence for every fix.

## Business problem

Many organisations accumulate cloud risk without noticing: over-permissioned identities, storage without account-level safeguards, weak network boundaries, and incomplete audit logging. When something goes wrong, nobody can easily say who had access or what changed. This project works through those problems as a security engineer would, from assessment to verified fix.

## Objectives

1. Build a reproducible lab environment with Terraform.
2. Run a baseline posture assessment and record every finding.
3. Prioritise findings by severity and business impact.
4. Replace over-permissive IAM policies with least-privilege policies and review trust policies.
5. Demonstrate temporary credentials through STS.
6. Secure S3 storage and verify CloudTrail logging.
7. Test both allowed and denied actions for each fix.
8. Re-run the assessment and compare before and after.
9. Destroy the lab and confirm no billable resources remain.

## Scope

**In scope:** a single AWS account, IAM, S3, basic VPC networking, CloudTrail, Terraform, and posture scanning with Prowler and Checkov.

**Out of scope:** production or third-party environments, threat detection and incident response, CI/CD security gates, container security, multi-account AWS Organizations, and any claim of regulatory compliance.

## Progress

| Area | Status |
|---|---|
| Starting-state review of the account | Done. See findings F-02 to F-06 in the register |
| Non-root IAM user with MFA, no access keys, read-only permissions | Tested: listing S3 buckets was allowed and creating a bucket was denied |
| Billing budget alerts | Configured, recipient verified. Alert delivery not tested |
| Repository protections (`.gitignore`) | `*.pem` rule tested. Other patterns configured only |
| Business case, threat model, architecture diagram | Done. The diagram is Mermaid and will be redrawn in draw.io at the end |
| Decision records | ADR-001 accepted. ADR-002 (build role) proposed, not yet tested |
| Cost and cleanup plan, limitations | Draft |
| Ubuntu toolset (AWS CLI, Terraform, Checkov, Prowler) | Installed. Checkov has been run on the code. The AWS CLI and Prowler have not been used against the account |
| Terraform scaffold with pinned provider | Done. Nothing deployed |
| Baseline static scan (Checkov) | Done: 11 checks passed, 4 failed (finding F-01) |
| Findings register | Drafted (F-01 to F-06). Ratings under review |
| Build role from ADR-002 | Planned |
| Terraform lab deployment | Planned |
| Prowler assessment of the live account | Planned |
| Remediation, validation and re-assessment | Planned |
| Final report | Planned |

## Starting-state findings

These were observed in the account before any changes:

- - At initial assessment (12 Nov 2026), all four account-level S3 Block Public Access settings were off. When the bucket list was viewed on 24 Nov 2026 as the read-only IAM user, no S3 buckets were listed, so actual bucket exposure could not be established. Further validation is planned during controlled S3 provisioning and remediation.
- Root was the only identity in daily use. CloudTrail event history showed activity by the root user.
- - No CloudTrail trail was listed in the console on 26 Nov 2026 (region viewed: N. Virginia). Event history was available, which covers 90 days of management events only..

## Decisions

- An IAM Identity Center setup was reviewed and not enabled in this account, because the setup flow would have created an AWS Organization with this account as its management account.- An IAM Identity Center setup was reviewed and not enabled in this account, because the setup flow would have created an AWS Organization with this account as its management account. See the [decision record](docs/decisions/001-everyday-identity.md).


## Documentation

- [Business case](docs/business-case.md)
- [Threat model](docs/threat-model.md)
- [Architecture](docs/architecture.md)
- [Decision records](docs/decisions/)
- [Evidence index](evidence/README.md)
- [Findings and remediation](docs/findings-and-remediation.md)
- [Terraform code](terraform/)
- [Cost and cleanup plan](docs/cost-and-cleanup.md)
- [Limitations](docs/limitations.md)

## Limitations so far

- - See the full list in [Limitations](docs/limitations.md).
- The single non-root user is read-only. A scoped identity for building the lab has not been designed yet.
- Nothing in this repository should be treated as production-ready.

## Privacy

Account IDs, email addresses, credentials and tokens are never committed. Screenshots are redacted before being added.
