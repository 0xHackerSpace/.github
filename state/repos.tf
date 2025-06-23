module "repo" {
  source = "./modules/project"
  project_name = "repo"
  org = var.GITHUB_ORGANIZATION
}


module "MLOps" {
  source = "./modules/project"
  project_name = "MLOps"
  org = var.GITHUB_ORGANIZATION
}