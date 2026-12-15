# DEVIATIONS from the Phase 1 concept

Every change from the submitted Phase 1 PDF is recorded here: what changed, why, and the evidence.

_No deviations so far._

## Implementation details (not deviations, recorded for transparency)

| Date | Detail | Reason |
|---|---|---|
| 2026-12-15 | Region is **eu-north-1 (Stockholm)**, not eu-central-1. Not a deviation: the Phase 1 PDF was updated to Stockholm before submission. | The AWS "Project" account's RegionFloor SCP only allows eu-north-1, us-east-1 and us-west-2; creating the state bucket in eu-central-1 failed with 403 AccessDenied. |
| 2026-12-15 | State bucket name is `globaledge-tfstate-<random suffix>` (via `bucket_prefix`). | S3 names are globally unique; avoids putting the account ID in the public repo. |
| 2026-12-15 | Backend settings are passed with `terraform init -backend-config=backend.hcl` (git-ignored; `backend.hcl.example` is committed). | Terraform does not allow variables in the `backend` block. Backend is still S3 with `use_lockfile = true`. |
| 2026-12-15 | State bucket also has a "deny non-HTTPS" bucket policy and `prevent_destroy`. | Extra hardening at no cost; protects the state from accidental deletion. |
