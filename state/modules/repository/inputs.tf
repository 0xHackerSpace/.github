
variable "repo_name" {
  description = "the repository name"
}
variable "repo_description" {
  description = "the repository description"
}
variable "webhooks" {
 description = "add the webhooks"
  type =map(string)
  default = {}
}

variable "environment" {
  description = "the enviroment"
  type = string
}

# variable "action_variables" {
#   description = "the action variables"
#   type = [string]
  
# }

# variable "action_secrets" {
#   description = "the action secrets"
#   type = [string]
# }


variable "org" {
  description = "the organization"
  type = string
}
