# GitHub App

variable "GH_APP_ID" {
  description = "GitHub App ID"
  type        = string
}

variable "GH_APP_PRIVATE_KEY" {
  description = "GitHub App ID"
  type        = string
}
variable "GH_APP_PRIVATE_KEY_NO_NEW_LINES" {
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
variable "TF_TOKEN_APP_TERRAFORM_IO" {
  description = "HCP Terraform token for app.terraform.io"
  type        = string
}
variable "MAIN_DOMAIN" {
  description = "Main domain for the organization"
  type        = string
}


variable "GH_TOKEN_AI_MODELS" {
  description = "GitHub token for AI models"
  type        = string
}

variable "GH_URL_AI_MODELS" {
  description = "GitHub URL for AI models"
  type        = string
}
variable "GH_AI_MODEL" {
  description = "GitHub AI model to use"
  type        = string
}


variable "DISCORD_BOT_WEBHOOK_URL" {
  description = "Discord bot webhook URL"
  type        = string
}
variable "CLOUDFLARE_API_TOKEN" {
  description = "Cloudflare API token"
  type        = string
  sensitive   = true
}
variable "CLOUDFLARE_API_KEY" {
  description = "Cloudflare API key"
  type        = string
  sensitive   = true
}
variable "VERCEL_API_TOKEN" {
  description = "Vercel API key"
  type        = string
  sensitive   = true
}
variable "TWILIO_ACCOUNT_SID" {
  description = "twilio account sid"
  type        = string
  sensitive   = true
}
variable "TWILIO_API_KEY" {
  description = "twilio api key"
  type        = string
  sensitive   = true
}
variable "HF_TOKEN" {
  description = "Huggin face token "
  type        = string
  sensitive   = true
}
