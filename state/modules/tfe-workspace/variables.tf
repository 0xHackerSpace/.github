# ---------------------------------------------------------------------------
# Identificação
# ---------------------------------------------------------------------------

variable "organization_name" {
  description = "The name of the TFE organization."
  type        = string
}

variable "workspace_name" {
  description = "the name of the workspace"
  type        = string
}

variable "project_name" {
  description = "The name of the TFE project. Resolved through a data source. Mutually exclusive with project_id."
  type        = string
  default     = null
}

variable "project_id" {
  description = "ID of the project where the workspace should be created. Takes precedence over project_name and avoids the data source lookup."
  type        = string
  default     = null
}

variable "description" {
  description = "A description for the workspace."
  type        = string
  default     = null
}

# ---------------------------------------------------------------------------
# Comportamento de run
# ---------------------------------------------------------------------------

variable "auto_apply" {
  description = "Whether to automatically apply changes when a Terraform plan is successful."
  type        = bool
  default     = null
}

variable "auto_apply_run_trigger" {
  description = "Whether to automatically apply changes for runs created by run triggers from another workspace."
  type        = bool
  default     = null
}

variable "queue_all_runs" {
  description = "Whether the workspace should start performing runs immediately after creation. When false, webhook-triggered runs are held until one run is queued manually."
  type        = bool
  default     = null
}

variable "speculative_enabled" {
  description = "Whether this workspace allows speculative plans. Set to false to stop plans running on pull requests."
  type        = bool
  default     = null
}

variable "allow_destroy_plan" {
  description = "Whether destroy plans can be queued on the workspace."
  type        = bool
  default     = null
}

variable "structured_run_output_enabled" {
  description = "Whether runs display output using the enhanced UI. When false, output is shown as plain text logs."
  type        = bool
  default     = null
}

variable "assessments_enabled" {
  description = "Whether to regularly run health assessments such as drift detection on the workspace."
  type        = bool
  default     = null
}

variable "terraform_version" {
  description = "Exact version or version constraint of Terraform to use for this workspace. Defaults to the latest available version."
  type        = string
  default     = null
}

variable "working_directory" {
  description = "A relative path that Terraform executes within. Defaults to the root of the repository."
  type        = string
  default     = null
}

variable "ssh_key_id" {
  description = "The ID of an SSH key to assign to the workspace, for cloning private submodules."
  type        = string
  default     = null
}

# ---------------------------------------------------------------------------
# Auto-destroy
# ---------------------------------------------------------------------------

variable "auto_destroy_at" {
  description = "RFC3339 timestamp at which every resource in the workspace is scheduled for deletion. Conflicts with auto_destroy_activity_duration."
  type        = string
  default     = null
}

variable "auto_destroy_activity_duration" {
  description = "Idle period after which an auto-destroy run is scheduled, as <number><unit> where unit is d or h. Conflicts with auto_destroy_at."
  type        = string
  default     = null

  validation {
    condition     = var.auto_destroy_activity_duration == null || can(regex("^[0-9]+[dh]$", var.auto_destroy_activity_duration))
    error_message = "auto_destroy_activity_duration must be of the form <number><unit>, where unit is \"d\" or \"h\" (e.g. \"14d\")."
  }
}

# ---------------------------------------------------------------------------
# Tags
# ---------------------------------------------------------------------------

variable "tag_names" {
  description = "A list of tag names for this workspace. Only lowercase letters, numbers, colons and hyphens are allowed."
  type        = set(string)
  default     = null
}

variable "tags" {
  description = "A map of key/value tags for this workspace."
  type        = map(string)
  default     = null
}

variable "ignore_additional_tag_names" {
  description = "Ignore tag_names not defined in config so they are not overwritten. Not recommended."
  type        = bool
  default     = null
}

variable "ignore_additional_tags" {
  description = "Ignore tags not defined in config so they are not overwritten. Not recommended."
  type        = bool
  default     = null
}

# ---------------------------------------------------------------------------
# VCS
# ---------------------------------------------------------------------------

variable "vcs_repo" {
  description = "Settings for the workspace's VCS repository, enabling the UI/VCS-driven run workflow. Omit for CLI- and API-driven runs."
  type = object({
    identifier                 = string
    branch                     = optional(string)
    ingress_submodules         = optional(bool)
    oauth_token_id             = optional(string)
    github_app_installation_id = optional(string)
    tags_regex                 = optional(string)
  })
  default = null

  validation {
    condition     = var.vcs_repo == null || var.vcs_repo.oauth_token_id == null || var.vcs_repo.github_app_installation_id == null
    error_message = "vcs_repo.oauth_token_id and vcs_repo.github_app_installation_id are mutually exclusive."
  }
}

variable "file_triggers_enabled" {
  description = "Whether to filter runs based on the changed files in a VCS push. When false, any push triggers a run."
  type        = bool
  default     = null
}

variable "trigger_prefixes" {
  description = "Repository-root-relative paths tracked for changes. Mutually exclusive with trigger_patterns."
  type        = list(string)
  default     = null
}

variable "trigger_patterns" {
  description = "Glob patterns describing the files monitored for changes. Mutually exclusive with trigger_prefixes."
  type        = list(string)
  default     = null
}

# ---------------------------------------------------------------------------
# Execução e remote state (via tfe_workspace_settings)
#
# Estes campos existem também em tfe_workspace, mas lá estão deprecados. O
# módulo os gerencia exclusivamente pelo recurso tfe_workspace_settings.
# ---------------------------------------------------------------------------

variable "execution_mode" {
  description = "Which execution mode to use. Valid values are \"remote\", \"local\" or \"agent\". When not specified, defaults to organization or project default."
  type        = string
  default     = null

  validation {
    condition     = var.execution_mode == null || contains(["remote", "local", "agent"], var.execution_mode)
    error_message = "execution_mode must be one of \"remote\", \"local\" or \"agent\"."
  }
}

variable "settings" {
  description = <<-EOT
    Execution and remote state settings, applied through tfe_workspace_settings.
    Leave null to inherit everything from the organization and project defaults.
    Note that once this object is set, omitting execution_mode resets the
    workspace to the organization default execution mode.
  EOT
  type = object({
    execution_mode            = optional(string)
    agent_pool_id             = optional(string)
    global_remote_state       = optional(bool)
    project_remote_state      = optional(bool)
    remote_state_consumer_ids = optional(set(string))
  })
  default = null

  validation {
    condition     = var.settings == null || var.settings.execution_mode == null || contains(["remote", "local", "agent"], var.settings.execution_mode)
    error_message = "settings.execution_mode must be one of \"remote\", \"local\" or \"agent\"."
  }

  validation {
    condition     = var.settings == null || var.settings.agent_pool_id == null || var.settings.execution_mode == "agent"
    error_message = "settings.agent_pool_id requires settings.execution_mode to be \"agent\"."
  }

  validation {
    condition     = var.settings == null || !(coalesce(var.settings.global_remote_state, false) && coalesce(var.settings.project_remote_state, false))
    error_message = "settings.global_remote_state and settings.project_remote_state cannot both be true."
  }

  validation {
    condition     = var.settings == null || var.settings.remote_state_consumer_ids == null || (!coalesce(var.settings.global_remote_state, false) && !coalesce(var.settings.project_remote_state, false))
    error_message = "settings.remote_state_consumer_ids requires both global_remote_state and project_remote_state to be false."
  }
}

# ---------------------------------------------------------------------------
# Procedência e ciclo de vida
# ---------------------------------------------------------------------------

variable "source_name" {
  description = "Friendly name of the application creating this workspace, shown as \"Created via <SOURCE NAME>\". Requires source_url. Changing it replaces the workspace."
  type        = string
  default     = null
}

variable "source_url" {
  description = "URL of the application creating this workspace. Requires source_name. Changing it replaces the workspace."
  type        = string
  default     = null
}

variable "force_delete" {
  description = "If true, the workspace is force deleted on destroy even when it still manages resources. Otherwise a safe delete is attempted."
  type        = bool
  default     = null
}
