
variable "environment_variables" {
  description = "add the environment variables"
  type =map(string)
  default = {}
}

variable "environment_secrets" {
  description = "add the environment secrets"
  type =map(string)
  default = {}
}
variable "webhooks" {
 description = "add the webhooks"
  type =map(string)
  default = {}
}

variable "project_name" {
  description = "the project name"
}

variable "org" {
  description = "the organization"
}
