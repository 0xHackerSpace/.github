output "id" {
  description = "The workspace ID."
  value       = tfe_workspace.this.id
}

output "name" {
  description = "Name of the workspace."
  value       = tfe_workspace.this.name
}

output "project_id" {
  description = "ID of the project the workspace belongs to."
  value       = tfe_workspace.this.project_id
}

output "html_url" {
  description = "The URL to the browsable HTML overview of the workspace."
  value       = tfe_workspace.this.html_url
}

output "resource_count" {
  description = "The number of resources managed by the workspace."
  value       = tfe_workspace.this.resource_count
}

output "effective_tags" {
  description = "Key/value tags for the workspace, including tags inherited from the parent project."
  value       = tfe_workspace.this.effective_tags
}

output "hyok_enabled" {
  description = "Whether HYOK is enabled for the workspace. HCP Terraform only."
  value       = tfe_workspace.this.hyok_enabled
}

output "inherits_project_auto_destroy" {
  description = "Whether the workspace inherits the project auto-destroy settings."
  value       = tfe_workspace.this.inherits_project_auto_destroy
}

output "settings_overwrites" {
  description = "Which execution settings come from the workspace itself instead of being inherited. Null when settings is not managed."
  value       = one(tfe_workspace_settings.this[*].overwrites)
}

output "execution_mode" {
  description = "The execution mode configured for the workspace."
  value       = try(one(tfe_workspace_settings.this[*].execution_mode), null)
}
