
resource "github_actions_environment_secret" "example_secret" {
  for_each        = var.environment_secrets
  repository      = var.repository_name
  environment     = var.environment_name
  secret_name     = each.key
  plaintext_value = each.value
}

resource "github_actions_environment_variable" "example_variable" {
  for_each        = var.environment_variables
  repository      = var.repository_name
  environment     = var.environment_name
  variable_name   = each.key
  value           = each.value
}
