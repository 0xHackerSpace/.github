

resource "github_repository" "repo" {
    name = "${var.project_name}"
    description = "My awesome codebase"
    visibility = "public"
}

resource "github_team" "team" {
    name = "${var.project_name}"
    description = "My awesome codebase"
}

resource "github_team_repository" "team_repo" {
  team_id    = github_team.team.id
  repository = github_repository.repo.name
  permission = "pull"
}