# METADATA
# title: RBAC Policy Rules
# description: Implements RBAC for open source community management
# scope: package
# authors:
# - 0xHackerSpace
# entrypoint: true

package community.rbac

# METADATA
# title: Role Hierarchy Definition
# description: Defines the role hierarchy and associated permissions
# scope: rule
roles := {
    "admin": {"manage_roles", "manage_repos", "approve_changes", "vote", "comment"},
    "manager": {"manage_repos", "approve_changes", "vote", "comment"},
    "approver": {"approve_changes", "vote", "comment"},
    "voter": {"vote", "comment"}
}

# METADATA
# title: Default Allow Rule
# description: Default deny if no explicit allow rule matches
# scope: rule
default allow := false

# METADATA
# title: Permission Check
# description: Helper to check if user has required role or higher
# scope: rule
has_permission(user_role, required_permission) {
    # Get permissions for users role
    role_permissions := roles[user_role]
    # Check if required permission exists in roles permission set
    required_permission in role_permissions
}

# METADATA
# title: Action Authorization
# description: Allows action if user has appropriate role permission
# scope: rule
allow {
    # Verify input contains required fields
    input.user.role
    input.requested_action
    
    # Normalize role to lowercase
    role := lower(input.user.role)
    
    # Check if role exists and has permission
    has_permission(role, input.requested_action)
}

# METADATA
# title: Missing Role Denial
# description: Denies access when role is missing or invalid
# scope: rule
deny[reason] {
    not input.user.role
    reason := "user role is required"
}

deny[reason] {
    role := lower(input.user.role)
    not roles[role]
    reason := sprintf("invalid role: %v", [input.user.role])
}

# METADATA
# title: Action Authorization Denial
# description: Denies access when action is not allowed for role
# scope: rule
deny[reason] {
    role := lower(input.user.role)
    not has_permission(role, input.requested_action)
    reason := sprintf("role %v cannot perform action %v", [role, input.requested_action])
}

# METADATA
# title: String Normalization
# description: Helper for case-insensitive string normalization
# scope: rule
lower(s) := x {
    x := lower_ascii(s)
}
