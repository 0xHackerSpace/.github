terramate run -- terraform plan


 terramate create \
  stacks/vpc \
  --name "Main VPC" \
  --description "Stack to manage the main VPC" --no-generate
Created stack /state/stacks/vpc


terramate create \
  module/gh_project \
  --name "gh_project" \
  --tags "github" \
  --description "Stack to manage the main VPC" --no-generate