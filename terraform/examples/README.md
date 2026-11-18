# Terraform local examples

The root example uses Terraform's built-in `terraform_data` resource only. It has no cloud provider, creates no cloud infrastructure, and needs no cloud credentials. The separate `aws-services/` example demonstrates AWS S3 and SQS; it can create billable resources and must be treated as an optional, approved cloud lab.

The [`catalog/`](./catalog/README.md) directory adds **50 standalone, provider-free Terraform examples**. Each numbered folder is a separate Terraform root; run Terraform from that example's folder, not from `catalog/`. The AWS examples remain separate and may create billable resources.

Run Terraform commands from this directory. Initialization may download Terraform components depending on the Terraform version and installation.

## Files and concepts

| File | What | Why | Use | Input / prerequisites | Output |
|---|---|---|---|---|---|
| `terraform.tf` | Declares the minimum Terraform version and no external providers. | Makes the example version requirement explicit and keeps it local-only. | `terraform init` | Terraform 1.4 or newer. | Initialized local working directory; no cloud provider is configured. |
| `main.tf` | Creates a `terraform_data` resource and calls a local child module. | Demonstrates resource arguments, references, dependency ordering, and module composition without provisioning infrastructure. | `terraform plan` then review; optionally `terraform apply` and `terraform destroy` for this local-only example. | Values from `variables.tf`; module source under `modules/labels`. | Local Terraform state describing the data resource and module output. |
| `variables.tf` | Defines typed project and environment inputs with validation. | Makes configuration reusable and catches unsupported values early. | Override with `-var` or a tfvars file. | `project_name` must be a 1–32 character lowercase identifier; environment must be `dev` or `test`. | Validated values used in the root module and child module. |
| `outputs.tf` | Exposes the resource payload and derived labels. | Makes selected results easy to inspect after planning or applying. | `terraform output` after apply. | A successfully applied local configuration. | Project name, environment, and module-generated labels. |
| `terraform.tfvars.example` | Shows safe sample input values. | Documents input shape without storing credentials. | Copy to `terraform.tfvars` or pass with `-var-file`; review values before use. | Edit project/environment values as needed. | Example values supplied to Terraform. |
| `.gitignore` | Excludes local state, plans, crash logs, and variable files. | Reduces accidental commits of generated state and locally supplied values. | Keep beside the Terraform root. | Git repository using this folder. | Matching local files are ignored by Git; this does not remove already tracked files. |
| `modules/labels/main.tf` | Child module builds a map of standard labels. | Demonstrates reusable, composable Terraform logic. | Called from the root module; normally not run by itself. | Child module inputs in `modules/labels/variables.tf`. | Local map of project and environment labels. |
| `modules/labels/variables.tf` | Defines typed child-module inputs. | Documents and validates the module interface. | Supplied by the root module call. | Project name and environment strings. | Validated module input values. |
| `modules/labels/outputs.tf` | Returns the module's label map. | Shows how modules publish a small, explicit interface. | Read through the root `labels` output. | Module evaluation. | Map output consumed by the root module. |
| `aws-services/README.md` | Explains the optional AWS service lab and safety checks. | Separates cloud operations from the no-provider local exercise. | Read before running any Terraform command in `aws-services/`. | AWS account approval, cost awareness, and correct identity/region. | A review checklist and instructions for the AWS sample. |
| `aws-services/main.tf` | Defines an AWS provider, private/versioned/encrypted S3 bucket, and SSE-enabled SQS queue. | Demonstrates common managed cloud services and baseline access/data protections. | In its directory, run `terraform init`, `validate`, and review `plan`; apply only with authorization. | AWS provider download; credentials from a secure external chain; unique bucket name and region. | Plan for real AWS resources; apply may incur costs and creates cloud state. |
| `aws-services/variables.tf` | Defines AWS region, bucket name, and queue name inputs with validation. | Keeps account-specific naming explicit and out of shared configuration. | Supply the bucket name as a command-line variable or an uncommitted tfvars file. | S3 bucket name must be globally unique and meet naming rules. | Validated values for the AWS provider and resources. |
| `aws-services/outputs.tf` | Exposes bucket and queue identifiers. | Demonstrates Terraform outputs for downstream use. | `terraform output` after an approved apply. | Existing applied resources and state. | Bucket name/ARN and queue URL/ARN. |
| `aws-services/.gitignore` | Ignores cloud example state, plans, and variable files. | Helps prevent accidental publication of state or local inputs. | Keep in the AWS example directory. | Git repository; still inspect staged changes. | Matching generated/local files ignored by Git. |
| `aws-services/.terraform.lock.hcl` | Records the selected AWS provider version and checksums. | Makes provider installation reproducible. | Commit after reviewing; change deliberately when upgrading the provider. | Generated by `terraform init`. | Pins provider selection and verifies downloaded packages. |

## Run the example

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
```

Review the plan. To see the local state lifecycle, optionally run `terraform apply` and inspect `terraform output`, then run `terraform destroy`. These commands affect only Terraform's local `terraform_data` resource/state, not cloud infrastructure.

State files and plan files can contain sensitive data in other projects. Do not commit `terraform.tfstate`, saved plans, or real `.tfvars` files. This example's `.gitignore` is a convenience, not a substitute for checking staged changes.

## More effective learning sequence

### Local fundamentals (safe; no provider credentials)

1. Read `terraform.tf` and identify the Terraform version constraint.
2. Run `terraform fmt -recursive`, `terraform init`, and `terraform validate`.
3. Run `terraform plan`; predict the resource and output values before reading the plan.
4. Change `environment` to `test` using `-var`, then compare plans:

   ```bash
   terraform plan -var="environment=test"
   ```

5. Change the project name and observe how the child-module labels change. Try an invalid environment and explain the validation error.
6. Only if you want to exercise local state, use `terraform apply`, inspect `terraform output`, and review `terraform destroy`. This root example does not provision cloud resources.

### Optional AWS service lab (real cloud resources)

Use [aws-services/README.md](./aws-services/README.md) as a separate exercise. It demonstrates S3, SQS, SNS, and DynamoDB. Identify the AWS account and region, review the full plan and expected costs, and obtain authorization before applying. Do not use this sample against production. Never commit credentials or state.

### Troubleshooting checkpoints

- **Provider initialization fails:** check Terraform version, provider network access, and the selected AWS provider constraints (for the AWS-only lab).
- **Variable validation fails:** read the constraint and correct the input rather than disabling validation.
- **Unexpected replace/destroy plan:** stop and inspect the changed argument and resource lifecycle; do not apply an unexplained plan.
- **State is missing or unexpected:** stop before import/apply/destroy; identify the working directory/backend and recover from an approved state backup.
