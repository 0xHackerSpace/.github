

terramate {
  config {
    run {
      env {
        TF_VAR_environment = env.ENVIRONMENT
      }
    }
  }
}



generate_hcl "repo.tf" {
  lets {
    repository = [terramate.stack.name]
  }

  content {
    tm_dynamic "resource" {
      for_each = let.repository
      iterator = value
      labels   = ["github_repository",value.value]
      content {
        name        = value.value
        description = "My awesome codebase"

        visibility = "public"

        template {
          owner                = globals.organization
          repository           = value.value
          include_all_branches = true
        }
      }

    }
    # resource "github_repository" "${globals.stack_values.name}" {
    #   name        = globals.stack_values.name
    #   description = "My awesome codebase"

    #   visibility = "public"

    #   template {
    #     owner                = globals.organization
    #     repository           = globals.stack_values.name
    #     include_all_branches = true
    #   }
    # }

  }
}