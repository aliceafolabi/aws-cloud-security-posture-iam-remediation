# Findings and remediation

Status: **Living document.** The severity ratings below are drafts for review. Nothing in the "Fixed" or "Verified" columns is claimed unless the evidence is listed.

## Severity scale
Severity combines **impact** (what an attacker or a mistake could do) with **likelihood** (how easy it is to reach).

| Level | Impact |
|---|---|
| High | Company data or access can be taken away, destroyed, exposed or controlled by someone else |
| Medium | Someone can add or change things, but the company keeps control and the access can be revoked |
| Low | Minimal effect, or read access to data that is not sensitive |

Read-only access can still rate High when the data it exposes is sensitive. Each rating is given for the **storyline organisation** described in the business case. Where the lab context makes the practical risk lower, that is noted.

## Status terms
- **Open:** found, not changed.
- **Mitigated:** a control is in place, but the weakness is not fully removed.
- **Fixed:** changed, not yet re-tested.
- **Verified:** changed and re-tested, with evidence.

## Register
| ID | Finding | Threat | Severity | Status |
|---|---|---|---|---|
| F-01 | IAM role policy allows every S3 action on every resource | T2 | High (lab: Medium) | Open |
| F-02 | Root user in everyday use | T1 | High | Mitigated |
| F-03 | Account-level S3 Block Public Access disabled | T3 | Medium | Open |
| F-04 | No CloudTrail trail listed in the region viewed | T5 | Medium | Open |
| F-05 | Budget alert recipients unverified, one with a domain typo | T7 | Low | Fixed |
| F-06 | First commit carries a personal email address | T6 | Low | Accepted |

## F-01: IAM role policy allows every S3 action on every resource
- **Resource:** `aws_iam_role_policy.lab_overbroad` (role `lab-overbroad-s3-role`) in `terraform/iam.tf`. Not deployed.
- **Source:** Checkov 3.4.14, checks CKV_AWS_355, CKV_AWS_290, CKV_AWS_289 and CKV_AWS_288.
- **Evidence:** [checkov-baseline-iam.txt](../evidence/scan-results/checkov-baseline-iam.txt)
- **Impact:** whoever can assume the role could read, overwrite or delete objects in any bucket, and change bucket permissions, including making data public.
- **Likelihood:** low in the lab, because the role trusts only the same account and no workload uses it. Higher in a real organisation, where roles like this gather users over time.
- **Severity:** High for the storyline organisation. Medium for the lab as deployed.
- **Remediation plan:** replace `s3:*` on `*` with only the actions and the one bucket the role needs (objective O4), then re-scan.
- **Status:** Open.

## F-02: Root user in everyday use
- **Evidence:** [cloudtrail-event-history-root-activity.png](../evidence/screenshots/phase2/cloudtrail-event-history-root-activity.png), [iam-dashboard-before.png](../evidence/screenshots/phase3/iam-dashboard-before.png)
- **Impact:** root cannot be limited by IAM policies. If it were compromised, the account, its billing and its closure would be lost.
- **Likelihood:** reduced by existing controls: root MFA was enabled and no active root access keys existed.
- **Severity:** High.
- **Action taken:** a non-root IAM user with MFA and no access keys was created and tested: listing buckets was allowed and creating one was denied (ADR-001).
- **Status:** Mitigated. Root is still used for IAM changes until the build role in ADR-002 is created and tested.

## F-03: Account-level S3 Block Public Access disabled
- **Evidence:** [s3-account-block-public-access.png](../evidence/screenshots/phase2/s3-account-block-public-access.png)
- **Impact:** a bucket made public by mistake would not be stopped at the account level.
- **Likelihood:** low today. No buckets were listed on 24 Nov 2026, so actual exposure could not be established.
- **Severity:** Medium.
- **Remediation plan:** enable account-level Block Public Access and test that a public bucket policy is refused.
- **Status:** Open.

## F-04: No CloudTrail trail listed in the region viewed
- **Evidence:** [cloudtrail-trails-list.png](../evidence/screenshots/phase5/cloudtrail-trails-list.png)
- **Impact:** activity older than the 90-day event history could not be investigated.
- **Limits:** only one Region was checked.
- **Severity:** Medium.
- **Remediation plan:** create one trail, deliver logs to a bucket, and confirm a real event can be found in them.
- **Status:** Open.

## F-05: Budget alert recipients unverified, one with a domain typo
- **Evidence:** [before](../evidence/screenshots/phase3/billing-budget-alerts-unverified-before.png), [verified](../evidence/screenshots/phase3/billing-budget-alert-verified-after.png), [typo fixed](../evidence/screenshots/phase3/billing-budget-typo-fixed-after.png)
- **Impact:** cost alerts might not be delivered, or might go to an unrelated domain.
- **Severity:** Low.
- **Action taken:** the misspelled recipient was replaced and the correct address was verified.
- **Status:** Fixed. Alert delivery at the 50% and 100% thresholds was not tested.

## F-06: First commit carries a personal email address
- **Source:** the repository's first commit was created by GitHub before the private-email setting was enabled.
- **Impact:** the address is visible in public history and could receive unwanted mail.
- **Severity:** Low. It is an address already used on a public CV.
- **Decision:** accepted. Later commits use the GitHub noreply address.
- **Status:** Accepted.

## Remediation records
None yet. Each fix will be recorded here with the before state, the change, and the test that was run.