resource "helm_release" "argocd" {
  name       = "argocd"
  namespace  = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = "10.19.0"

  create_namespace = true

  values = [
    file("${path.module}/values.yaml")
  ]

  wait    = true
  timeout = 600

  #reject terraform plans involving destruction or replacesment of this release
  #while lifecycle rule remains configured.
  #It does not prevent in-place Helm upgrades
  lifecycle {
  prevent_destroy = true
  }
}
