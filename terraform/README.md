# Terraform

This folder keeps Terraform learning material separate from the other DevOps topics.

- [`index.html`](./index.html) — Terraform learning path and lesson links.
- [`examples/`](./examples/) — provider-free local exercises for Terraform basics, including 50 isolated catalog examples.
- [`examples/aws-services/`](./examples/aws-services/) — optional AWS S3, SQS, SNS, and DynamoDB configuration. It can create billable cloud resources; read its README and review identity, region, and plans before any apply.
- [`aws-services/`](./aws-services/) — 27 standalone AWS service folders, each with a separate Terraform root and input requirements. Review its catalog before initializing or planning; many examples can create billable resources.

## Start learning

Begin with the browser lessons, then run the provider-free example:

```bash
cd examples
terraform fmt -recursive
terraform init
terraform validate
terraform plan
```

The root example uses Terraform's built-in `terraform_data` resource and does not provision cloud infrastructure. Keep the AWS sample separate; only use it in an authorized account after reviewing cost and cleanup requirements.
