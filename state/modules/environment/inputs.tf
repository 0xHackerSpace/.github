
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

variable "environment_name" {
  description = "the enviroment"
  type = string
  
}

variable "repository_name" {
  description = "the repository name"
  type = string
  
}