## CI/CD — auto-deploy on push
Pushing to `main` triggers GitHub Actions to upload `site/` to the storage account's
`$web` container. Infrastructure is provisioned separately by Terraform (run locally);
the pipeline only ships content, so its credential is limited to blob upload.

## Status
- [x] M1 — static website provisioned with Terraform; live URL
- [x] M2 — GitHub Actions auto-deploys content on every push
- [ ] M3 — <standout> + README, diagram, teardown
