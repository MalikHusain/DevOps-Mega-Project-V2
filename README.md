# DevOps Mega Project

Welcome to the DevOps Mega Project! This repository provides a complete, production-ready DevOps platform leveraging Terraform, Kubernetes, Helm, ArgoCD, Prometheus, Grafana, and GitHub Actions.

## Architecture

```mermaid
flowchart TD
    Developer -->|Push Code| GitHub[GitHub Repository]
    GitHub -->|Trigger| GHA[GitHub Actions CI/CD]
    GHA -->|Build & Push| Registry[(Container Registry)]
    Terraform -->|Provision| K8s[Local Kubernetes Cluster]
    ArgoCD -->|Sync Manifests| K8s
    GHA -->|Update Tag| GitHub
    K8s -->|Expose App| AppService
```

## Technologies Used

* **Infrastructure as Code**: Terraform
* **Containerization**: Docker
* **Orchestration**: Kubernetes (Docker Desktop/Kind/Minikube)
* **Package Management**: Helm
* **GitOps & Continuous Deployment**: ArgoCD
* **Continuous Integration**: GitHub Actions
* **Monitoring**: Prometheus & Grafana
* **Application**: Node.js Express

## Setup & Local Deployment

### 1. Prerequisites

* Docker Desktop (with Kubernetes enabled) or `kind` or `minikube`
* Terraform installed
* kubectl installed
* Helm installed

### 2. Infrastructure Setup (Terraform)

This sets up ArgoCD and Monitoring on your local cluster.

```bash
cd terraform
terraform init
terraform plan
terraform apply -auto-approve
```

### 3. Deploy Application via GitOps (ArgoCD)

```bash
# Apply ArgoCD Project and Application Set
kubectl apply -f argocd/project.yaml
kubectl apply -f argocd/application.yaml
# Or use ApplicationSet for dynamic provisioning
# kubectl apply -f argocd/applicationset.yaml
```

### 4. Accessing Services

#### ArgoCD UI
```bash
# Port forward
kubectl port-forward svc/argocd-server -n argocd 8080:443
# Access via https://localhost:8080
# Username: admin
# Password: kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d
```

#### Grafana UI
```bash
# Port forward
kubectl port-forward svc/monitoring-grafana -n monitoring 3000:80
# Access via http://localhost:3000
# Username: admin
# Password: prom-operator
```

#### Application
```bash
# Access the application locally via Ingress (requires ingress-nginx to be installed on your local cluster)
# Alternatively, port-forward directly to the service:
kubectl port-forward svc/application-chart -n mega-project-prod 8081:80
# Access via http://localhost:8081
```

## Future Migration to AWS EKS

We have included a starter Terraform template for migrating from a local cluster to AWS EKS in the `terraform/eks-template` directory.

To use it in the future:
1. Ensure you have valid AWS credentials configured (`aws configure`).
2. Navigate to `terraform/eks-template`.
3. Review `variables.tf` and customize.
4. Run `terraform init` and `terraform apply`.
5. Update `kubeconfig` to point to the new cluster.
6. Re-run the main terraform scripts to deploy ArgoCD and Monitoring to the new EKS cluster.
7. Update ArgoCD application definitions to target the new cluster if using ApplicationSet.

## Security Practices

* **Trivy Scanning**: CI pipeline includes vulnerability scanning.
* **Non-Root Containers**: The application Dockerfile sets up and runs as a non-root user.
* **Network Policies**: Kubernetes NetworkPolicies restrict lateral movement between pods.
* **Secrets Management**: Secrets are not checked into version control. Use `.gitignore` and `secrets-template.yaml` (integrate with SOPS or External Secrets Operator for prod).

## Troubleshooting

* **Pods stuck in Pending**: Check local cluster resources (CPU/Memory). Docker Desktop may need more memory allocated.
* **ArgoCD OutOfSync**: Ensure the git repository URL is publicly accessible or credentials are provided in ArgoCD.
