resource "github_actions_organization_variable" "domain_variable" {
  variable_name   = "domain_variable"
  visibility      = "private"
  value           = "hackerspace.ianoliv.com.br"
}