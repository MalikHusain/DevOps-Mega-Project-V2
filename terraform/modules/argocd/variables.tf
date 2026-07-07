variable "namespace" {
  description = "Namespace for ArgoCD"
  type        = string
  default     = "argocd"
}

variable "chart_version" {
  description = "Helm chart version for ArgoCD"
  type        = string
  default     = "5.46.7"
}
