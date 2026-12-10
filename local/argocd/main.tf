module "argocd" {
  source = "../../modules/argocd"

  release_name  = "argocd"
  namespace     = "argocd"
  chart_version = "10.19.0"

  helm_values = [
    file("${path.module}/values.yaml")
  ]

  create_namespace = true
  timeout          = 600
}
