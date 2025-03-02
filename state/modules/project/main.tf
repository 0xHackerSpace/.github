locals {
  project_name = var.project_name
  environment_name = "DEV"
  environment_variables = {
    EXAMPLE="teste"
  }
  environment_secrets = {
    SECRETS="teste"
  }
}




module "repository" {
  source           = "../repository"
  repo_name        = var.project_name
  repo_description = "My awesome codebase"
  org              = var.org
  environment      = local.environment_name
}

module "environment_variables" {
  source           = "../environment"
  repository_name  = var.project_name
  environment_name      = local.environment_name
  environment_variables = local.environment_variables
  environment_secrets = local.environment_secrets
}




# resource "github_repository" "repo" {
#     name = "${locals.project_name}"
#     description = "My awesome codebase"
#     visibility = "public"
# }

# resource "github_team" "team" {
#     name = "${locals.project_name}"
#     description = "My awesome codebase"
# }

# resource "github_team_repository" "team_repo" {
#   team_id    = github_team.team.id
#   repository = github_repository.repo.name
#   permission = "pull"
# }
