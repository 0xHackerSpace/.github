


resource "github_actions_organization_secret" "example_secret" {
  for_each        = var.environment_secrets
  secret_name      = each.key
  visibility      = "private"
  encrypted_value = each.value
}

resource "github_actions_organization_variable" "example_variable" {
  for_each        = var.environment_variables
  variable_name      = each.key
  visibility      = "private"
  value           = each.value
}
