variable "kube_context" {
  description = "Target Kubernetes cluster context"
  type        = string
}

variable "argocd_release_name" {
  description = "Argo CD Helm release name"
  type        = string
  default     = "argocd"
}

variable "argocd_namespace" {
  description = "Argo CD Kubernetes namespace"
  type        = string
  default     = "argocd"
}

variable "argocd_chart_version" {
  description = "Argo CD Helm chart version"
  type        = string
}

variable "argocd_timeout" {
  description = "Helm operation timeout in seconds"
  type        = number
  default     = 600

  validation {
    condition     = var.argocd_timeout > 0
    error_message = "Timeout must be greater than zero."
  }
}

variable "argocd_create_namespace" {
  description = "Create the Argo CD namespace"
  type        = bool
  default     = true
}
