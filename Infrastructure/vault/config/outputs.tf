# -----------------------------------------------------------------------------
# Outputs useful for onboarding application teams
# -----------------------------------------------------------------------------

output "kv_mount_path" {
  description = "KV v2 mount path"
  value       = vault_mount.kvv2.path
}

output "approle_auth_path" {
  description = "AppRole auth method path"
  value       = vault_auth_backend.approle.path
}

output "app_slot_ids" {
  description = "List of provisioned application slot IDs"
  value       = sort(keys(var.app_slots))
}

output "app_policies" {
  description = "Map of app slot → policy name"
  value = {
    for id, p in vault_policy.app : id => p.name
  }
}

output "approle_role_names" {
  description = "Map of app slot → AppRole role_name"
  value = {
    for id, r in vault_approle_auth_backend_role.app : id => r.role_name
  }
}

output "approle_role_ids" {
  description = "Map of app slot → AppRole role_id (non-sensitive)"
  value = {
    for id, r in vault_approle_auth_backend_role.app : id => r.role_id
  }
}

output "ldap_auth_enabled" {
  description = "Whether LDAP (Active Directory) auth is enabled"
  value       = var.enable_ldap_auth
}

output "oidc_auth_enabled" {
  description = "Whether OIDC (Okta) auth is enabled"
  value       = var.enable_oidc_auth
}

output "onboarding_hint" {
  description = "Quick reminder of the onboarding pattern"
  value       = <<-EOT
    1. Share the role_id for the assigned slot (from approle_role_ids output).
    2. Generate a wrapped secret_id with a short wrap TTL:
         vault write -f -wrap-ttl=5m auth/${var.approle_path}/role/approle-<slot>/secret-id
    3. Application authenticates with role_id + secret_id and receives a token
       limited to policy-app-<slot>.
    4. Application reads from ${var.kv_mount_path}/data/apps/<slot>/*
  EOT
}
