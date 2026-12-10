output "argocd_release_name" {
  description = "Argo CD Helm release name"
  value       = module.argocd.release_name
}

output "argocd_namespace" {
  description = "Argo CD namespace"
  value       = module.argocd.namespace
}

output "argocd_chart_version" {
  description = "Argo CD Helm chart version"
  value       = module.argocd.chart_version
}

output "argocd_status" {
  description = "Argo CD Helm release status"
  value       = module.argocd.status
}
