# Limitations

Status: **Living document.** Updated at the end of each phase.

## Scope and environment
- Single AWS account, single Region (us-east-1). No real customer data.
- The account is on the AWS Free plan, which is time-limited and restricted to select services. It is not a production setup.
- Findings come from this lab only and are not a statement about any other environment.

## Identity and access
- The root user is still used for IAM changes until the build role in ADR-002 is built and tested.
- The everyday IAM user has a permanent password. This is weaker than short-lived federated credentials, and IAM Identity Center was not enabled (see ADR-001).
- The user's group name does not describe its permissions. The actual policy is documented in ADR-001.
- ReadOnlyAccess can read stored data. This is acceptable only because the lab holds no real data.
- MFA at sign-in was observed, but that sign-in was not screenshotted.
- It is not verified that credentials issued by `aws login` satisfy an MFA condition on the build role. This will be tested.
- ADR-002 is a proposal. None of its policies has been tested.

## Logging and monitoring
- Only one Region was checked for CloudTrail trails. Event history covers 90 days of management events only.
- Billing alert delivery has not been tested. Whether the budget counts credits as spend has not been verified.

## Repository and evidence
- The first commit in this repository was made by GitHub before the private-email setting was enabled, so it carries a personal email address. Later commits use the GitHub noreply address.
- Only the `*.pem` rule in `.gitignore` has been tested. Screenshots are checked for account identifiers by hand, so this depends on care and not on tooling.

## Tooling
- Terraform 1.17.1 was installed from a downloaded archive and checked against the published SHA-256 list. The signature on that list was not verified.
- The AWS CLI was installed with AWS's installer. The optional signature check was skipped.
- Checkov and Prowler run under Python 3.12 from uv, in isolated environments. Their downloaded packages were not individually reviewed, and the environment pulls from third-party sources.
- Terraform is not the newest release (1.17.3 was announced when this was written).
- The permissions Prowler needs have not been confirmed against the identities in this account.

## Architecture
- The diagram is drawn in Mermaid. It will be redrawn in draw.io at the end of the project.
- Network details beyond the default VPC have not been reviewed.
- Most EC2 permissions in ADR-002 cannot be limited by resource name, so the draft limits them by Region instead.