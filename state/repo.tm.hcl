

# terramate {
#   config {
#     run {
#       env {
#         TF_VAR_environment = env.ENVIRONMENT
#       }
#     }
#   }
# }


generate_hcl "repo.tf" {
  lets {
    repository   = [terramate.stack.name]
    organization = "0xHackerSpace"
  }
  condition   = tm_contains(terramate.stack.tags, "repo")

  content {
    tm_dynamic "resource" {
      for_each = let.repository
      iterator = value
      labels   = ["github_repository", value.value]
      content {
        name        = value.value
        description = "My awesome codebase"

        visibility = "public"

        # template {
        #   owner                = let.organization
        #   repository           = value.value
        #   include_all_branches = true
        # }
      }

    }
    tm_dynamic "resource" {
      for_each = let.repository
      iterator = value
      labels   = ["github_team", "${value.value}_team"]
      content {
        name        = value.value
        description = "My awesome codebase"

      }

    }

    # tm_dynamic "resource" {
    #   for_each = let.repository
    #   iterator = value
    #   labels   = ["github_team_repository", "${value.value}_team_repo"]
    #   content {
    #     team_id    = github_team.example_team.id
    #     repository = github_repository.example.name
    #     permission = "pull"

    #   }

    # }


  }
}