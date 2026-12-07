# Terraform + GitHub Actions — Static Website on Azure

A static website provisioned as code with Terraform and deployed by a CI/CD pipeline on
every push. Infrastructure is defined in version-controlled HCL; a GitHub Actions workflow
ships content to Azure Storage static-website hosting and verifies the live site responds.

**Live site:** <https://davisand.z14.web.core.windows.net>
**Stack:** Terraform (IaC) · Azure Storage static website · GitHub Actions (CI/CD)

## Architecture

```mermaid
flowchart LR
    dev["Edit site/ in VS Code"] -->|git push| gh["GitHub repo"]
    gh -->|triggers| act["GitHub Actions pipeline"]
    act -->|"az blob upload-batch"| web["$web container"]
    act -->|"curl smoke test"| web
    web --> live["Live site (*.web.core.windows.net)"]
    tf["Terraform (run locally)"] -.->|provisions| sa[("Azure Storage account")]
    sa --- web
```

## How it works

- **Terraform** creates the resource group, storage account, and static-website config (run locally; infra changes are infrequent and need higher privilege).
- **GitHub Actions** deploys `site/` to the `$web` container on every push to `main`, then smoke-tests the live URL (fails the run on non-200).
- The repo is the single source of truth — no manual portal edits (those cause drift and get overwritten on the next deploy).

## Setup

1. `terraform init && terraform apply` (needs `az login` + `ARM_SUBSCRIPTION_ID`)
2. Add `AZURE_STORAGE_KEY` as a GitHub Actions secret
3. Push to `main` → pipeline deploys automatically

## Security notes

- `terraform.tfstate` (contains the account key) is gitignored — never committed.
- Anonymous blob access disabled (`allow_nested_items_to_be_public = false`).
- Pipeline auth uses a storage account key for simplicity; a scoped managed identity via
  OIDC would be the production upgrade.

## Teardown

`terraform destroy` removes all resources (~$0 while running; LRS Standard).
