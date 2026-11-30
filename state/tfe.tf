
data "tfe_organization" "HackerSpace" {
  name = "0xHackerSpace"
}

data "tfe_organization" "aRabbitHole" {
  name = "aRabbitHole"
}
data "tfe_organization" "IanOliv" {
  name = "IanOliv"
}


module "tfe-projects" {
  source = "./modules/tfe-project"

  for_each = local.projects

  organization_name    = data.tfe_organization.HackerSpace.name
  project_name         = each.value.name
  project_variable_set = each.value.variable_set

}
module "tfe-projects-aRabbitHole" {
  source = "./modules/tfe-project"

  for_each = local.projects

  organization_name    = data.tfe_organization.aRabbitHole.name
  project_name         = each.value.name
  project_variable_set = each.value.variable_set

}
# module "tfe-projects-IanOliv" {
#     source = "./modules/tfe-project"

#     for_each = local.projects

#     organization_name = data.tfe_organization.IanOliv.name
#     project_name = each.value.name
#     project_variable_set = each.value.variable_set

# }




data "tfe_workspace" "github" {
  name         = "github"
  organization = data.tfe_organization.HackerSpace.name
}


resource "tfe_notification_configuration" "test" {
  name             = "Discord Run Alerts for notifications"
  enabled          = true
  destination_type = "generic"
  url_wo           = "https://my-worker.0xhackerspace.workers.dev"
  url_wo_version   = 1
  token            = random_id.webhook_secret.hex
  workspace_id     = data.tfe_workspace.github.id
  triggers = ["run:created",
  "run:planning", "run:needs_attention", "run:applying", "run:completed", "run:errored", "assessment:check_failure", "assessment:drifted", "assessment:failed", "workspace:auto_destroy_reminder", "workspace:auto_destroy_run_results"]
}

