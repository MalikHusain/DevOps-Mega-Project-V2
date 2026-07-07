# Terraform EKS Configuration Templates

> **Note**: This project is configured for **Local Kubernetes (Docker Desktop / minikube)** deployment. The Terraform files in this directory are kept as **templates** for future cloud migration.

## Prerequisites for AWS Deployment
If you decide to deploy to AWS EKS later, you will need to:

1. Create an AWS Account.
2. Install the AWS CLI and configure credentials:
   ```bash
   aws configure
   # Provide your AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY
   ```
3. Generate an SSH Key pair in the project root:
   ```bash
   ssh-keygen -t rsa -b 4096 -f mega-project-key
   ```
4. Replace any placeholder values in `variables.tf` or `ec2.tf` (if applicable).

## Provisioning Infrastructure
Once credentials are set, you can provision the infrastructure:

```bash
cd terraform
terraform init
terraform plan
terraform apply --auto-approve
```

After Terraform completes, use `eksctl` to create the cluster as described in the main project instructions.
