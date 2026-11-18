# AWS Terraform service catalog

Each child directory is an **independent Terraform root** containing one `main.tf` example for a specific AWS service. Start with the provider-free exercises in [`../examples/`](../examples/README.md); these AWS examples require Terraform, the AWS provider, authorized credentials, and a reviewed region/account.

> **Cost and safety:** Do not run `terraform apply` just to try these examples. Several create billable resources or change DNS/IAM/security settings. For each folder, run `terraform init`, `terraform fmt -check`, `terraform validate`, and inspect `terraform plan` first. Use a disposable, approved account, least-privilege credentials, and a cleanup plan. Never commit credentials, secret values, Terraform state, or saved plans.

The `.gitignore` in this catalog excludes per-example caches, state, plans, crash logs, and local variable files. Provider lock files (`.terraform.lock.hcl`) are intentionally not ignored; commit them after reviewing provider selections.

## Service examples

| Folder | Service / concept | Inputs and prerequisites | What the example creates | Cost / impact notes |
|---|---|---|---|---|
| `s3/` | S3 object storage | Globally unique bucket name. | Private bucket with ownership controls, public access block, versioning, and encryption. | Storage, requests, and retained versions may incur charges. |
| `sqs/` | SQS message queue | Queue name. | Encrypted standard queue. | Requests/storage may incur charges. |
| `sns/` | SNS publish/subscribe | Topic name. | Topic only; no subscription or message delivery endpoint. | Usage-based charges; no notification is sent by this example. |
| `dynamodb/` | DynamoDB key-value data | Table name. | On-demand table with a string partition key. | On-demand reads/writes and storage may incur charges. |
| `cloudwatch-logs/` | CloudWatch Logs | Log group name. | Log group with 7-day retention. | Ingestion and retained data may incur charges. |
| `cloudwatch-alarm/` | CloudWatch metric alarm | Alarm name; sample metric is illustrative. | CPU utilization alarm with no notification action. | Alarm charges may apply; no EC2 instance is created. |
| `ecr/` | Elastic Container Registry | Repository name. | Private image repository with scan-on-push and encryption. | Image storage and scanning usage may incur charges. |
| `ssm-parameter-store/` | Systems Manager Parameter Store | Parameter name. | Standard, non-secret String parameter with a placeholder value. | Do not put credentials in this example. |
| `kms/` | Key Management Service | Key description. | Customer-managed symmetric key with rotation enabled and a 30-day deletion window. | KMS keys and API usage may incur charges; deletion is delayed. |
| `vpc/` | Virtual Private Cloud | CIDR block. | Isolated VPC with DNS support; no internet gateway or NAT. | VPC itself is generally no-cost; do not assume internet access. |
| `subnet/` | VPC subnet | VPC ID, non-overlapping subnet CIDR, and availability zone. | One private-by-default subnet. | Requires an existing VPC; CIDR must fit the VPC range and not overlap another subnet. |
| `security-group/` | VPC security group | VPC ID. | Security group with no ingress rules and no explicitly added egress rules. | Requires an existing VPC; review any later rule additions carefully. |
| `ec2-instance/` | EC2 compute | AMI ID, subnet ID, security group ID, instance type. | Private-address-only, encrypted-root-volume instance with no SSH key or user data. | **Billable compute/storage**; ensure the AMI and network are valid. |
| `ebs-volume/` | Elastic Block Store | Availability zone. | Encrypted 1-GiB gp3 volume, unattached. | **Storage is billable** while it exists. |
| `lambda/` | Lambda function | Existing execution role ARN and a local `function.zip` package. | Python function with a placeholder handler and no trigger. | Invocations, duration, and logs may incur charges. |
| `eventbridge/` | EventBridge scheduled rule | Rule name. | Disabled sample schedule rule, with no target. | No invocation occurs unless enabled and connected to a target. |
| `api-gateway/` | API Gateway HTTP API | API name. | HTTP API with no routes, integration, or stage. | Requests may incur charges once configured and used. |
| `route53/` | Route 53 DNS record | Existing hosted zone ID, DNS record name, and target value. | Example CNAME record. | **Changes live DNS** when applied; use only a test zone you control. |
| `ecs/` | Elastic Container Service | Cluster name. | ECS control-plane cluster only; no tasks or capacity. | Cluster alone typically has no charge; tasks/infrastructure can cost money. |
| `eks/` | Elastic Kubernetes Service | Cluster name, existing IAM role ARN, private subnet IDs. | EKS control plane with private endpoint access only. | **Billable control plane** plus any nodes/networking; high-impact cloud lab. |
| `efs/` | Elastic File System | Name. | Encrypted file system without mount targets. | **Storage/throughput can be billable**; no workload can mount it yet. |
| `rds/` | Relational Database Service | Sensitive password input; default VPC/subnet configuration must be available. | Encrypted, private MySQL database with backup retention and deletion protection. | **Potentially high ongoing cost**; do not use production or real credentials. Deletion protection must be disabled before destroy; retain/handle the final snapshot deliberately. |
| `elasticache/` | ElastiCache Memcached | Cluster ID, subnet group, security-group IDs. | One-node Memcached cache cluster. | **Billable compute**; requires existing network resources. |
| `secrets-manager/` | Secrets Manager metadata | Secret name. | Secret metadata only; does not create or store a secret value. | Secret storage incurs cost; never add a real value to this example. |
| `cloudtrail/` | CloudTrail audit trail | Trail name and existing S3 bucket name. | Multi-region trail configuration. | Requires an appropriate bucket policy; trail events/storage may incur charges. |
| `cognito/` | Cognito user directory | User-pool name. | User pool with self-sign-up disabled. | Pricing depends on active users and features; no users are created. |
| `step-functions/` | Step Functions workflow | State machine name and existing execution role ARN. | Minimal Pass-state state machine; not started automatically. | State transitions may incur charges if executions are started. |
| `.gitignore` | Ignore rules shared by all independent service roots. | Helps keep local state, provider caches, plans, and variable values out of version control. | Keep at this catalog root. | Git; review staged changes because ignore rules do not untrack files. | Matching generated/local files ignored across service directories. |

## Learning workflow

For one service folder, change into that folder and inspect the configuration before running Terraform:

```bash
cd s3
terraform init
terraform fmt -check
terraform validate
terraform plan -var="bucket_name=your-globally-unique-test-name"
```

Each folder is an independent Terraform state boundary. Do not initialize at this catalog root. Inputs that refer to existing infrastructure (for example VPC, subnet, role, hosted zone, and security group IDs) are intentionally explicit rather than silently creating dependencies. Review every plan's creates, updates, replacements, and destroys. Destroy only resources in a disposable lab after checking data retention and dependencies.

### Suggested progression

1. Start with S3, SQS, SNS, DynamoDB, CloudWatch Logs, and ECR to learn resource arguments and outputs.
2. Move to VPC, subnet, and security-group examples; draw the dependency graph before adding network rules.
3. Study service integrations (Lambda, EventBridge, API Gateway, ECS, and Step Functions) and identify required roles, artifacts, and triggers.
4. Treat EC2, EBS, RDS, ElastiCache, EFS, EKS, KMS, Route 53, and CloudTrail as review-only until you understand their costs and deletion/availability implications.
5. After each exercise, record the plan, required inputs, service dependencies, and cleanup steps. Do not apply a plan unless specifically approved.

The EC2, RDS, EKS, and ElastiCache examples use illustrative sizing/version values; confirm current service availability, quotas, subnet capacity, security boundaries, pricing, and organizational policy before any authorized lab deployment.
