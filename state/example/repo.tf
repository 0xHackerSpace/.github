// TERRAMATE: GENERATED AUTOMATICALLY DO NOT EDIT

resource "github_repository" "example" {
  description = "My awesome codebase"
  name        = "example"
  visibility  = "public"
  template {
    include_all_branches = true
    owner                = globals.organization
    repository           = "example"
  }
}
