---
applyTo: '**/*.rego'
---
# OPA Documentation Instructions
This directory contains instructions for generating documentation for Open Policy Agent (OPA) policies written in Rego. Follow the guidelines below to ensure your documentation is clear, comprehensive, and useful for users.

each rule should have a corresponding documentation block that includes:
- **title**: The name of the rule.
- **description**: A brief description of what the rule does.
- **scope**: A list of parameters the rule accepts, along with their types and description

EXAMPLE:
```rego

# METADATA
# title: My rule
# description: A rule that determines if x is allowed.
# scope: rule
# authors:
# - John Doe <john@example.com>
# entrypoint: true
allow if {
  ...
}
```