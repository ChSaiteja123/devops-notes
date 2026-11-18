# devops-notes
<div align="center">

# DevOps Notes

### A local-first path from the command line to cloud-native delivery

Learn the tools, practice with focused examples, and build up to complete DevOps workflows.

[Browse the course](./index.html) · [Explore hands-on catalogs](#hands-on-example-catalogs)

</div>

---

## Explore the learning path

| Track | Focus | Lessons |
|---|---|---|
| **Foundations** | Version control and operating systems | [Git](./git/index.html) · [Linux](./linux/index.html) |
| **Containers** | Images, containers, and local services | [Docker](./docker/index.html) |
| **Infrastructure** | Infrastructure as code and configuration management | [Terraform](./terraform/index.html) · [Ansible](./ansible/index.html) |
| **Automation** | Build and delivery pipelines | [Jenkins](./jenkins/index.html) |
| **Cloud native** | Cloud services, orchestration, and declarative delivery | [Cloud](./cloud/index.html) · [Kubernetes](./kubernetes/index.html) · [GitOps](./gitops/index.html) |

### Learning roadmap

```mermaid
flowchart TD
    A["Foundations: Git and Linux"] --> B["Containers: Docker and Compose"]
    B --> C["Infrastructure as code: Terraform"]
    B --> D["Configuration automation: Ansible"]
    C --> E["CI/CD: Jenkins"]
    D --> E
    B --> F["Orchestration: Kubernetes"]
    E --> F
    G["Cloud fundamentals"] --> C
    G --> F
    F --> H["Delivery model: GitOps"]
```

## Hands-on example catalogs

Use the guides for prerequisites, commands, expected results, and cleanup notes.

| Catalog | Examples |
|---|---|
| [Kubernetes manifests](./kubernetes/manifests/README.md) | 51 manifests plus Kustomize examples |
| [Ansible playbooks](./ansible/examples/README.md) | 50 local playbooks |
| [Dockerfiles](./docker/examples/dockerfiles/README.md) | 50 Dockerfile examples |
| [Docker Compose](./docker/examples/compose/README.md) | 50 Compose configurations |
| [Terraform](./terraform/examples/catalog/README.md) | 50 standalone, provider-free examples |
| [Docker service labs](./docker/services/README.md) | Compose-based local services |
| [Terraform AWS examples](./terraform/examples/aws-services/README.md) · [AWS service catalog](./terraform/aws-services/README.md) | Optional cloud exercises |

### Delivery flow

```mermaid
flowchart LR
    A["Change in Git"] --> B["CI pipeline and tests"]
    B --> C["Build container image"]
    C --> D["Publish image"]
    D --> E["Update desired deployment state"]
    E --> F["GitOps controller"]
    F --> G["Kubernetes reconciles workload"]
    G --> H["Observe health and results"]
    H -. "feedback" .-> A
```

## Suggested route

1. **Start with the basics:** Git and Linux.
2. **Build and run:** use Docker and Compose locally.
3. **Automate:** practice provider-free Terraform and local Ansible playbooks.
4. **Orchestrate and deliver:** move on to Kubernetes and GitOps.
5. **Go further:** explore Jenkins and cloud services after reviewing their prerequisites and costs.

## Practice safely

> Prefer local, disposable labs. Review manifests, plans, inventory, and permissions before applying changes.

Some examples can modify local files, start containers, retain named volumes, or create billable cloud resources. Follow each catalog's setup and cleanup guidance. Never commit credentials, plaintext secrets, Terraform state, or saved plans.

---

<div align="center">

[Open the DevOps course](./index.html)

</div>
