
variable "project_name" {
  type = string
  description = "the project name"
}

variable "project_description" {
  type = string
  description = "the project description"
}

variable "org" {
  type = string
  description = "the organization"
}

variable "environment_name" {
  type = string
  description = "the environment name"
}


variable "environment_variables" {
  type = object({
  })
  description = "the environment variables, key-value pairs where the key is the variable name and the value is the variable value"
}



variable "environment_secrets" {
  type = object({

  })
  description = "the environment secrets, key-value pairs where the key is the secret name and the value is the secret value"
}
