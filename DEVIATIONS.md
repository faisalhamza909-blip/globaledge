# Deviations from the concept

Changes compared to the submitted concept are listed here.

No deviations so far.

## Implementation details

- Region is eu-north-1 (Stockholm). The AWS account only allows a few regions and creating the state bucket in eu-central-1 failed with 403 AccessDenied, so the concept already used Stockholm when it was submitted.
- The state bucket name gets a random suffix (bucket_prefix), because S3 names are global and the account ID should not be in a public repo.
- Backend settings are passed with terraform init -backend-config=backend.hcl. That file is git-ignored, backend.hcl.example is committed. Terraform does not allow variables in the backend block.
- The state bucket denies non-HTTPS requests and has prevent_destroy, so the state cannot be deleted by accident.
