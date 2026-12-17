module "argocd" {
  source = "../../../modules/argocd"

  release_name  = var.argocd_release_name
  namespace     = var.argocd_namespace
  chart_version = var.argocd_chart_version

  helm_values = [
    file("${path.module}/values.yaml")
  ]

  create_namespace = var.argocd_create_namespace
  timeout          = var.argocd_timeout
}
