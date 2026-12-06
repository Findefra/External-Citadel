# -----------------------------------------------------------------------------
# AppRole Auth Method (primary for the 15 application slots)
# -----------------------------------------------------------------------------

resource "vault_auth_backend" "approle" {
  type        = "approle"
  path        = var.approle_path
  description = "AppRole auth for application workloads"
}

# -----------------------------------------------------------------------------
# Active Directory / LDAP Auth Method (soft-prepared)
# Enable by setting enable_ldap_auth = true and filling LDAP variables.
# -----------------------------------------------------------------------------

resource "vault_auth_backend" "ldap" {
  count = var.enable_ldap_auth ? 1 : 0

  type        = "ldap"
  path        = "ldap"
  description = "Active Directory (LDAP) authentication"
}

resource "vault_ldap_auth_backend" "ad" {
  count = var.enable_ldap_auth ? 1 : 0

  path           = vault_auth_backend.ldap[0].path
  url            = var.ldap_url
  binddn         = var.ldap_binddn
  bindpass       = var.ldap_bindpass
  userdn         = var.ldap_userdn
  userattr       = var.ldap_userattr
  groupdn        = var.ldap_groupdn
  groupfilter    = var.ldap_groupfilter
  groupattr      = var.ldap_groupattr
  insecure_tls   = false
  starttls       = true
}

# -----------------------------------------------------------------------------
# Okta / OIDC Auth Method (soft-prepared)
# Enable by setting enable_oidc_auth = true and filling OIDC variables.
# -----------------------------------------------------------------------------

resource "vault_auth_backend" "oidc" {
  count = var.enable_oidc_auth ? 1 : 0

  type        = "oidc"
  path        = "oidc"
  description = "Okta (OIDC) authentication"
}

resource "vault_jwt_auth_backend" "okta" {
  count = var.enable_oidc_auth ? 1 : 0

  path               = vault_auth_backend.oidc[0].path
  type               = "oidc"
  oidc_discovery_url = var.oidc_discovery_url
  oidc_client_id     = var.oidc_client_id
  oidc_client_secret = var.oidc_client_secret
  default_role       = var.oidc_default_role
  bound_issuer       = var.oidc_discovery_url
}

resource "vault_jwt_auth_backend_role" "okta_default" {
  count = var.enable_oidc_auth ? 1 : 0

  backend        = vault_jwt_auth_backend.okta[0].path
  role_name      = var.oidc_default_role
  role_type      = "oidc"
  token_policies = ["default"]

  user_claim            = "sub"
  groups_claim          = "groups"
  oidc_scopes           = ["openid", "profile", "email", "groups"]
  bound_audiences       = length(var.oidc_bound_audiences) > 0 ? var.oidc_bound_audiences : [var.oidc_client_id]
  allowed_redirect_uris = [
    "http://localhost:8250/oidc/callback",
    "https://vault.example.com:8200/ui/vault/auth/oidc/oidc/callback"
  ]
}
