# module "repo" {
#   source = "./modules/project"
#   project_name = "repo"
#   org = var.GITHUB_ORGANIZATION
#   project_description = "Repository for managing GitHub Actions and Terraform state"
#   environment_name = "default"
#   environment_variables = {
#     TF_TOKEN_APP_TERRAFORM_IO = var.TF_TOKEN_APP_TERRAFORM_IO
#   }
#   environment_secrets = {
#     GH_APP_PRIVATE_KEY = var.GH_APP_PRIVATE_KEY
#     GH_APP_ID = var.GH_APP_ID
#     GH_APP_INSTALLATION_ORGANIZATION_ID = var.GH_APP_INSTALLATION_ORGANIZATION_ID
#   }
# }


# module "MLOps" {
#   source = "./modules/project"
#   project_name = "MLOps"
#   org = var.GITHUB_ORGANIZATION
# }