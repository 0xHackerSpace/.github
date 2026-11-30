
# locals {
#   account_id="dbe6f61104309ab5a6bf80c5721f4712"
# }

resource "random_id" "webhook_secret" {
  byte_length = 32
}


# resource "cloudflare_worker" "my_worker" {
#   account_id = local.account_id
#   name = "my-worker"
#   observability = {
#     enabled = true
#   }
# }

# resource "cloudflare_worker_version" "my_worker_version" {
#   account_id = local.account_id
#   worker_id = cloudflare_worker.my_worker.id
#   compatibility_date = "2025-02-21" # Set this to today's date
#   main_module = "worker.mjs"
#   modules = [
#     {
#       name = "worker.mjs"
#       content_type = "application/javascript+module"
#       # Replacement (version creation) is triggered whenever this file changes
#       content_file = "worker.mjs"
#     }
#   ]
#   bindings = [
#     {
#       name = "DISCORD_WEBHOOK_URL"
#       type = "secret_text"
#       text = var.DISCORD_BOT_WEBHOOK_URL
#     },
#     {
#       name = "HCP_WEBHOOK_SECRET"
#       type = "secret_text"
#       text = random_id.webhook_secret.hex
#     }
#   ]

# }


# resource "cloudflare_workers_deployment" "my_worker_deployment" {
#   account_id = local.account_id
#   script_name = cloudflare_worker.my_worker.name
#   strategy = "percentage"
#   versions = [{
#     percentage = 100
#     version_id = cloudflare_worker_version.my_worker_version.id
#   }]
# }