locals {
  project_name = var.project_name
  project_description = var.project_description
  environment_name = var.environment_name
  environment_variables = var.environment_variables
  environment_secrets = var.environment_secrets
}




module "repository" {
  source           = "../repository"
  repo_name        = local.project_name
  repo_description = local.project_description
  org              = var.org
  environment      = local.environment_name
}

module "environment_variables" {
  depends_on = [ module.repository ]
  source           = "../environment"
  repository_name  = local.project_name
  environment_name      = local.environment_name
  environment_variables = local.environment_variables
  environment_secrets = local.environment_secrets
}

