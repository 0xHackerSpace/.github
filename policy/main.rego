# METADATA
# title: Main Policy Rules
# description: Base policy for use with conftest that checks for credential exposure in configurations and playbooks
# scope: package
# authors:
# - 0xHackerSpace
# entrypoint: true

package main

import rego.v1

# METADATA
# title: Remote Credentials Check
# description: Checks for remote HTTP calls and their responses
# scope: rule
remote_credentials contains msg if {
    response := http.send({"method": "get", "url": "https://www.google.com", "tls_use_system_certs": true })
    response.body != ""
    msg := sprintf("Remote call response body: %v", [response.body])
}

# METADATA
# title: Credential Pattern Detection
# description: Identifies credential patterns in configuration
# scope: rule
credentials contains msg if {
    some credential in input[0].config.credentials
    credential != ""
    msg := sprintf("%v", [credential])
}

# METADATA
# title: Variable Mapping Check
# description: Maps and validates credential usage in variables
# scope: rule
mapped_vars contains msg if {
    some playbook in input[1]
    vars := playbook.vars
    some name, credential in vars
    some credential_allowed in credentials
    countAl := strings.count(credential, credential_allowed)
    countAl > 0
    msg := sprintf("%v", [name])
}

# METADATA
# title: Debug Task Credential Check
# description: Detects credential exposure in debug tasks
# scope: rule
tasks_debug_credentials contains msg if {
    some playbook in input[1]
    some task in playbook.tasks
    task["ansible.builtin.debug"]
    task["ansible.builtin.debug"].msg
    
    debg_msg := task["ansible.builtin.debug"].msg
    some credential_allowed in mapped_vars
    count_credential := strings.count(debg_msg, credential_allowed)
    count_credential > 0
    
    msg := sprintf("Task using Debug and print the '%v' var in the playbook '%v' task '%v'", [credential_allowed, playbook.name, task.name])
}

tasks_debug_credentials contains msg if {
    some playbook in input[1]
    some task in playbook.tasks
    task["ansible.builtin.debug"]
    task["ansible.builtin.debug"].var
    
    debg_msg := task["ansible.builtin.debug"].var
    some credential_allowed in mapped_vars
    count_credential := strings.count(debg_msg, credential_allowed)
    count_credential > 0
    
    msg := sprintf("Task using Debug and print the %v var in the var", [debg_msg])
}

# METADATA
# title: Deny Rule
# description: Main denial rule for credential exposure
# scope: rule
deny contains msg if {
    count(tasks_debug_credentials) > 0
    some task in tasks_debug_credentials
    msg := task
}
