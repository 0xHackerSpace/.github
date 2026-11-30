
module "tfe-workspace" {
  source            = "./modules/tfe-workspace"
  organization_name = data.tfe_organization.HackerSpace.name

  project_name   = "config"
  workspace_name = "wrapper-api"
}

module "tfe-workspace-voice-agent" {
  source            = "./modules/tfe-workspace"
  organization_name = data.tfe_organization.HackerSpace.name

  project_name   = "config"
  workspace_name = "voice-agent"
}



resource "tfe_variable" "test" {
  key              = "CLOUDFLARE_API_TOKEN"
  value_wo         = var.CLOUDFLARE_API_TOKEN
  value_wo_version = 2
  sensitive        = true
  category         = "env"
  workspace_id     = module.tfe-workspace.id
  description      = "a useful description"
}
resource "tfe_variable" "hf_token" {
  key              = "HF_TOKEN"
  value_wo         = var.HF_TOKEN
  value_wo_version = 1
  sensitive        = true
  category         = "env"
  workspace_id     = module.tfe-workspace.id
  description      = "a useful description"
}

resource "tfe_variable" "var-workspace-voice-agent" {
  key              = "CLOUDFLARE_API_TOKEN"
  value_wo         = var.CLOUDFLARE_API_TOKEN
  value_wo_version = 2
  sensitive        = true
  category         = "env"
  workspace_id     = module.tfe-workspace-voice-agent.id
  description      = "a useful description"
}

resource "tfe_variable" "var-workspace-voice-agent-twilio-sid" {
  key              = "TWILIO_ACCOUNT_SID"
  value_wo         = var.TWILIO_ACCOUNT_SID
  value_wo_version = 1
  sensitive        = true
  category         = "env"
  workspace_id     = module.tfe-workspace-voice-agent.id
  description      = "a useful description"
}
resource "tfe_variable" "var-workspace-voice-agent-twilio-key" {
  key              = "TWILIO_API_KEY"
  value_wo         = var.TWILIO_API_KEY
  value_wo_version = 1
  sensitive        = true
  category         = "env"
  workspace_id     = module.tfe-workspace-voice-agent.id
  description      = "a useful description"
}
