output "argocd_server" {
  description = "ArgoCD Server access instructions"
  value       = "Run 'kubectl port-forward svc/argocd-server -n argocd 8080:443' to access ArgoCD at https://localhost:8080"
}

output "grafana_server" {
  description = "Grafana Server access instructions"
  value       = "Run 'kubectl port-forward svc/monitoring-grafana -n monitoring 3000:80' to access Grafana at http://localhost:3000"
}
