variable "release_name" {
  description = "Argo CD Helm release name"
  type        = string
  default     = "argocd"
}

variable "namespace" {
  description = "Kubernetes namespace"
  type        = string
  default     = "argocd"
}

variable "chart_version" {
  description = "Argo CD Helm chart version"
  type        = string
}

variable "helm_values" {
  description = "YAML configuration for the Helm release"
  type        = list(string)
}

variable "create_namespace" {
  description = "Create the namespace if it does not exist"
  type        = bool
  default     = true
}

variable "timeout" {
  description = "Helm operation timeout in seconds"
  type        = number
  default     = 600
}
