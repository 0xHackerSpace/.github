data "tfe_project" "this" {
  count = var.project_id == null && var.project_name != null ? 1 : 0

  name         = var.project_name
  organization = var.organization_name
}

resource "tfe_workspace" "this" {
  name         = var.workspace_name
  organization = var.organization_name
  project_id   = local.project_id
  description  = var.description

  # Comportamento de run
  auto_apply                    = var.auto_apply
  auto_apply_run_trigger        = var.auto_apply_run_trigger
  queue_all_runs                = var.queue_all_runs
  speculative_enabled           = var.speculative_enabled
  allow_destroy_plan            = var.allow_destroy_plan
  structured_run_output_enabled = var.structured_run_output_enabled
  assessments_enabled           = var.assessments_enabled
  terraform_version             = var.terraform_version
  working_directory             = var.working_directory
  ssh_key_id                    = var.ssh_key_id

  # Auto-destroy
  auto_destroy_at                = var.auto_destroy_at
  auto_destroy_activity_duration = var.auto_destroy_activity_duration

  # Tags
  tag_names                   = var.tag_names
  tags                        = var.tags
  ignore_additional_tag_names = var.ignore_additional_tag_names
  ignore_additional_tags      = var.ignore_additional_tags

  # VCS
  file_triggers_enabled = var.file_triggers_enabled
  trigger_prefixes      = var.trigger_prefixes
  trigger_patterns      = var.trigger_patterns

  dynamic "vcs_repo" {
    for_each = var.vcs_repo == null ? [] : [var.vcs_repo]
    content {
      identifier                 = vcs_repo.value.identifier
      branch                     = vcs_repo.value.branch
      ingress_submodules         = vcs_repo.value.ingress_submodules
      oauth_token_id             = vcs_repo.value.oauth_token_id
      github_app_installation_id = vcs_repo.value.github_app_installation_id
      tags_regex                 = vcs_repo.value.tags_regex
    }
  }

  # Procedência e ciclo de vida
  source_name  = var.source_name
  source_url   = var.source_url
  force_delete = var.force_delete

  lifecycle {
    precondition {
      condition     = local.project_id != null
      error_message = "Either project_id or project_name must be provided."
    }

    precondition {
      condition     = var.project_id == null || var.project_name == null
      error_message = "project_id and project_name are mutually exclusive."
    }

    precondition {
      condition     = var.trigger_prefixes == null || var.trigger_patterns == null
      error_message = "trigger_prefixes and trigger_patterns are mutually exclusive."
    }

    precondition {
      condition     = var.auto_destroy_at == null || var.auto_destroy_activity_duration == null
      error_message = "auto_destroy_at and auto_destroy_activity_duration are mutually exclusive."
    }

    precondition {
      condition     = (var.source_name == null) == (var.source_url == null)
      error_message = "source_name and source_url must be set together."
    }

    precondition {
      condition     = try(var.vcs_repo.tags_regex, null) == null || (var.trigger_prefixes == null && var.trigger_patterns == null)
      error_message = "vcs_repo.tags_regex conflicts with trigger_prefixes and trigger_patterns."
    }
  }
}

# Modo de execução, agent pool e compartilhamento de state. Estes campos também
# existem em tfe_workspace, porém deprecados lá; gerenciar nos dois lugares
# causa drift permanente, então o módulo só usa este recurso.
resource "tfe_workspace_settings" "this" {
  count = var.settings == null && var.execution_mode == null ? 0 : 1

  workspace_id = tfe_workspace.this.id

  execution_mode = coalesce(var.execution_mode, try(var.settings.execution_mode, null))
  agent_pool_id  = try(var.settings.agent_pool_id, null)

  global_remote_state       = try(var.settings.global_remote_state, null)
  project_remote_state      = try(var.settings.project_remote_state, null)
  remote_state_consumer_ids = try(var.settings.remote_state_consumer_ids, null)
}
