
generate_hcl "version.tf" {
  content {
    terraform {
      required_providers {
        github = {
          source  = globals.github.source
          version = globals.github.version
        }
      }
      required_version = ">= 1.0"
      cloud {
        organization = globals.organization
        workspaces {
          name = globals.workspaces.name
        }
      }
    }
    provider "github" {
      owner = var.GITHUB_ORGANIZATION
      app_auth {
        id              = var.GH_APP_ID
        installation_id = var.GH_APP_INSTALLATION_ORGANIZATION_ID
        pem_file        = var.GH_APP_PRIVATE_KEY
        # pem_file        = file(var.GH_APP_PRIVATE_KEY_PATH) # this is for local file
      }
    }

  }
}