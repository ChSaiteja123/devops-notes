# GitOps local examples

These files demonstrate a small GitOps repository structure. The Kustomize base and development overlay can be rendered locally without applying anything. The Argo CD `Application` is a template and must be customized before use.

## Files and concepts

| File | What | Why | Use | Input / prerequisites | Output |
|---|---|---|---|---|---|
| `k8s/base/kustomization.yaml` | Lists the base Deployment and Service resources for Kustomize. | Defines the shared desired state in a reproducible bundle. | From this directory: `kubectl kustomize k8s/base`. | `kubectl` with Kustomize support and the referenced files. | Rendered Kubernetes YAML; this command does not apply it. |
| `k8s/base/deployment.yaml` | Two-replica Nginx Deployment in namespace `gitops-demo`. | Provides a simple desired workload for reconciliation practice. | Render with the base or dev overlay. | Cluster only if applying; image pull access and capacity. | A Deployment and its Pods when applied. |
| `k8s/base/service.yaml` | ClusterIP Service selecting the base Deployment Pods. | Gives the workload a stable in-cluster endpoint. | Render with Kustomize. | Matching Deployment labels; cluster required only for apply. | Service `gitops-demo-web`. |
| `k8s/overlays/dev/kustomization.yaml` | Development overlay includes the base and applies a patch. | Keeps environment-specific changes separate from shared base resources. | `kubectl kustomize k8s/overlays/dev`. | Local Kustomize support and the base directory. | Rendered dev desired state with one replica; no cluster changes until applied. |
| `k8s/overlays/dev/replicas-patch.yaml` | Strategic merge patch sets the development Deployment to one replica. | Demonstrates a small, reviewable environment override. | Included by the dev overlay. | Deployment name, API version, and namespace must match the base. | Dev Deployment rendered with one replica. |
| `argocd/application.yaml` | Argo CD Application template pointing to a repository path and destination. | Shows how a controller can reconcile Git-held desired state. | Replace placeholders and inspect the diff before applying to a cluster. | Argo CD installed; valid repo URL/revision/path; appropriate project/destination permissions. | Argo CD Application object; manual sync only unless changed. |
| `.github/workflows/validate.yaml` | GitHub Actions workflow template that renders Kustomize output on pull requests and pushes. | Validates renderability without cluster credentials or deployment. | Copy it to the repository's root `.github/workflows/` directory to activate it; the path filters already target this example's manifests. | GitHub Actions; hosted runner with kubectl installed. | Once activated, CI reports render-validation success/failure and does not deploy. |

## Local render and review

```bash
kubectl kustomize k8s/base
kubectl kustomize k8s/overlays/dev
```

Compare the output and review changes before considering an apply. To test in a disposable local cluster, use `kubectl diff -k k8s/overlays/dev`, then apply only if you intend to change that cluster.

The Argo CD template contains `REPLACE-ME` placeholders. It has no automated sync, self-heal, or pruning enabled. Replace its repository URL and path with a repository you control, verify the destination and permissions, and inspect Argo CD's diff before syncing. Never commit credentials or secrets into GitOps manifests.
