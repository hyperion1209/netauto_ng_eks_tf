locals {
  accounts             = { dev = "540883426016", prod = "279191903917" }
  project_name         = "netauto-ng-eks"
  region               = "us-west-2"
  permanent_workspaces = ["dev", "prod"]
  profile              = contains(local.permanent_workspaces, terraform.workspace) ? terraform.workspace : "dev"
  namespace            = lower(join("-", [local.project_name, terraform.workspace]))
  cluster_name         = local.namespace
}
