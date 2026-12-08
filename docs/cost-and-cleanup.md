# Cost and cleanup plan

Status: **Draft.** Nothing described here has been deployed yet.

## Account situation
The account was opened in late October 2026 on the AWS Free plan, with Free Tier credits that had not been used at the time of writing (7 Dec 2026). The Free plan ends after six months or when credits run out, whichever comes first. Joining AWS Organizations or Control Tower would upgrade the account to a Paid plan and expire the credits, so neither is used (see ADR-001).

## Lab scope (to be confirmed)
| Resource | Weakness it models | Threat | Notes |
|---|---|---|---|
| IAM role with a deliberately too-broad policy | Excessive permissions | T2 | Named with the `lab-` prefix. No user or workload uses it |
| S3 bucket with weak settings, holding dummy files only | Exposed storage | T3 | No real data at any point |
| VPC security group with an open administrative port, with no server attached | Weak network boundaries | T4 | The rule is configuration only, and nothing runs behind it |
| One CloudTrail trail and a log bucket | Missing audit logging | T5 | Management events only |

## Cost facts
### Checked against AWS documentation
- The first copy of management events delivered to S3 in each region is free. A second copy is charged, so only one trail is created.
- Log files stored in S3 incur storage charges.
- Data events are charged per event delivered, and CloudTrail Insights are charged per event analysed. Both are left off.
- Using KMS-managed encryption on S3 buckets can generate a large number of KMS management events in CloudTrail, so no customer-managed KMS key is used.

### Not verified
- The current S3 storage rate. The amounts are expected to be very small, but no figure is claimed.
- Whether each lab service is on the Free plan's eligible list. This is checked before deployment.
- Whether the $5 budget counts credits as spend. The credit balance on the Billing page is used as the main meter.

## Rules
1. One AWS Region (us-east-1).
2. One trail, management events only. No data events, no Insights, no CloudTrail Lake.
3. No EC2 instances, NAT gateways, Elastic IPs or load balancers.
4. No customer-managed KMS keys.
5. No AWS Organizations or Control Tower.
6. All lab resources start with `lab-`.
7. Only dummy files are stored.
8. The $5 budget alert stays in place. The Billing page is checked after each working session.

## Order of work
1. Write the Terraform.
2. Run Checkov on the code, before anything exists in AWS.
3. Review `terraform plan`.
4. Deploy the minimum needed for scanning and tests.
5. Scan the account with Prowler.
6. Fix selected findings and re-test.
7. Re-scan and compare.
8. Destroy everything and verify.

## Cleanup procedure
1. Run `terraform destroy` from the same folder, under the same build role.
2. Lab buckets are configured so they can be emptied during destroy. This setting is for the lab only.
3. Verify each of the following in the console:
   - No bucket with the `lab-` prefix remains.
   - No `lab-` security group remains.
   - The Trails page lists no trail.
   - No `lab-` IAM role remains.
4. Check the Billing page the next day for unexpected charges.
5. The Terraform state file stays on the workstation and is never committed.

## Cost log
| Date | Action | Expected cost | Observed |
|---|---|---|---|
| | | | |