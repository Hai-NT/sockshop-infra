output "release_name" {
  description = "Argo CD Helm release name"
  value       = helm_release.this.name
}

output "namespace" {
  description = "Argo CD namespace"
  value       = helm_release.this.namespace
}

output "chart_version" {
  description = "Installed Helm chart version"
  value       = helm_release.this.version
}

output "status" {
  description = "Helm release status"
  value       = helm_release.this.status
}
