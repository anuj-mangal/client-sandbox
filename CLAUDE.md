# nap-sandbox

GCP infrastructure for the New Amsterdam implementation sandbox environments, managed via Terraform.

## Structure

```
infra/
  modules/
    project-apis/     # Enables a list of GCP service APIs on a given project
  envs/
    dev/               # client-sandbox-dev
    test/              # client-sandbox-test
    prod/              # client-sandbox-prod
```

Each environment under `infra/envs/` is a standalone Terraform root module with its own
backend and state file. There are no Terraform workspaces — dev/test/prod are fully
separate `terraform init`/`plan`/`apply` invocations, run from their own directory.

## State

Each project has its own dedicated GCS bucket for Terraform state (one bucket per
project, not shared), following the principle that IAM on the state bucket should
scope to that environment's own access boundary:

- `gs://client-sandbox-dev-tfstate`
- `gs://client-sandbox-test-tfstate`
- `gs://client-sandbox-prod-tfstate`

These buckets are provisioned out-of-band (via `gcloud`), not by the Terraform config
they back — a Terraform config should never manage the bucket that stores its own state.

## Projects

All three GCP projects (`client-sandbox-dev`, `client-sandbox-test`, `client-sandbox-prod`)
were created manually in the GCP console/CLI, not by Terraform. The following APIs were
enabled manually and are being brought under Terraform management via `terraform import`
(see `infra/envs/<env>/main.tf` for the exact list per environment):

- Cloud Run (`run.googleapis.com`)
- Cloud Workflows (`workflows.googleapis.com`)
- Cloud Scheduler (`cloudscheduler.googleapis.com`)
- Pub/Sub (`pubsub.googleapis.com`)
- Eventarc (`eventarc.googleapis.com`)
- BigQuery (`bigquery.googleapis.com`)
- Cloud Storage (`storage.googleapis.com`)
- Secret Manager (`secretmanager.googleapis.com`)
- Cloud KMS (`cloudkms.googleapis.com`)
- Cloud Build (`cloudbuild.googleapis.com`)

## Working in an environment

```bash
cd infra/envs/dev   # or test / prod
terraform init
terraform plan
```

Authenticated via `gcloud auth login` (interactive user) and
`gcloud auth application-default login` (ADC for the Google Terraform provider).
