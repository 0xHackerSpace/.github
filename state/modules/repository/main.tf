

resource "github_repository" "repo" {
    name = "${var.repo_name}"
    description = "${var.repo_description}"
    visibility = "public"
    auto_init = true    
}

resource "github_repository_environment" "env" {
    repository = github_repository.repo.name
    environment = var.environment
}   

