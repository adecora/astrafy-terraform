# THC: Provision GCP Infrastructure with Terraform

This project uses Terraform to provision Google Cloud resources for a data warehouse.

- [ ] Create a new Google Cloud project.
- [ ] Provision a service account with the necessary BigQuery permissions.
- [ ] Create the BigQuery datasets for staging and data marts.

## Requirements

- GCP account
- [Terraform](https://developer.hashicorp.com/terraform/downloads)
- [Google Cloud CLI](https://cloud.google.com/sdk/docs/install)

## Agent Skills

The project includes agent skills under `.agents/skills/`:

- `google-cicd-terraform` ([Google skills](https://skills.sh/google/skills/google-cicd-terraform)) — GCP Terraform best practices, GCS backend, least-privilege IAM, and troubleshooting.
- `terraform-style-guide` ([Hashicorp agent skills](https://skills.sh/hashicorp/agent-skills/terraform-style-guide)) — HashiCorp's official HCL style conventions.

They are tracked in `skills-lock.json`. Install or restore them with:

```bash
npx skills install
```

## References

- [Terraform Google Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [dbt and BigQuery](https://docs.getdbt.com/guides/bigquery?step=1&version=2)

## License

MIT
