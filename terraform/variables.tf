variable "kubeconfig_path" {
  description = "Path to the kubeconfig file"
  type        = string
  default     = "~/.kube/config"
}

variable "kube_context" {
  description = "Kubernetes context to use"
  type        = string
  default     = "docker-desktop" # Can be kind-kind, minikube, or docker-desktop
}

variable "install_monitoring" {
  description = "Flag to install monitoring stack"
  type        = bool
  default     = true
}
