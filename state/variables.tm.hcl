
generate_hcl "variables.tf" {
  condition   = !tm_contains(terramate.stack.tags, "module")
  content {

    variable "GH_APP_ID" {
      description = "GitHub App ID"
      type        = string
    }

    variable "GH_APP_PRIVATE_KEY" {
      description = "GitHub App ID"
      type        = string
    }

    variable "GH_APP_PRIVATE_KEY_PATH" {
      description = "GitHub App ID"
      type        = string
    }

    variable "GH_APP_INSTALLATION_ORGANIZATION_ID" {
      description = "GitHub App Installation ID"
      type        = string
    }

    variable "GITHUB_ORGANIZATION" {
      description = "GitHub organization name"
      type        = string
    }
  }
}

# generate_hcl "terraform.tfvars"{

#   content {
#     GH_APP_ID = "${env.GH_APP_ID}"
#     GH_APP_PRIVATE_KEY_PATH = "${env.GH_APP_PRIVATE_KEY_PATH}"
#     GH_APP_INSTALLATION_ORGANIZATION_ID = "${env.GH_APP_INSTALLATION_ORGANIZATION_ID}"
#     GITHUB_ORGANIZATION = "${env.GITHUB_ORGANIZATION}"
#     GH_APP_PRIVATE_KEY = "${env.GH_APP_PRIVATE_KEY }"
#   }

# }