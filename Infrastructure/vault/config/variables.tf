# -----------------------------------------------------------------------------
# Core
# -----------------------------------------------------------------------------

variable "kv_mount_path" {
  description = "Path at which the KV v2 secrets engine will be mounted"
  type        = string
  default     = "secret"
}

variable "approle_path" {
  description = "Path at which the AppRole auth method will be enabled"
  type        = string
  default     = "approle"
}

# -----------------------------------------------------------------------------
# ApplicationSlots (15)
# -----------------------------------------------------------------------------

variable "app_slots" {
  description = "Map of application slots to create. Key is the app id (e.g. app-01)."
  type = map(object({
    description = optional(string, "")
  }))

  default = {
    "app-01" = { description = "Application slot 01" }
    "app-02" = { description = "Application slot 02" }
    "app-03" = { description = "Application slot 03" }
    "app-04" = { description = "Application slot 04" }
    "app-05" = { description = "Application slot 05" }
    "app-06" = { description = "Application slot 06" }
    "app-07" = { description = "Application slot 07" }
    "app-08" = { description = "Application slot 08" }
    "app-09" = { description = "Application slot 09" }
    "app-10" = { description = "Application slot 10" }
    "app-11" = { description = "Application slot 11" }
    "app-12" = { description = "Application slot 12" }
    "app-13" = { description = "Application slot 13" }
    "app-14" = { description = "Application slot 14" }
    "app-15" = { description = "Application slot 15" }
  }
}

variable "default_token_ttl" {
  description = "Default token TTL (seconds) for application AppRoles"
  type        = number
  default     = 3600
}

variable "default_token_max_ttl" {
  description = "Default token max TTL (seconds) for application AppRoles"
  type        = number
  default     = 14400
}

# -----------------------------------------------------------------------------
# Feature flags for human auth methods
# -----------------------------------------------------------------------------

variable "enable_ldap_auth" {
  description = "Enable Active Directory / LDAP auth method"
  type        = bool
  default     = false
}

variable "enable_oidc_auth" {
  description = "Enable Okta / OIDC auth method"
  type        = bool
  default     = false
}

# -----------------------------------------------------------------------------
# LDAP (Active Directory) settings
# -----------------------------------------------------------------------------

variable "ldap_url" {
  description = "LDAP URL (e.g. ldaps://ad.example.com:636)"
  type        = string
  default     = ""
}

variable "ldap_binddn" {
  description = "DN Vault uses to bind to LDAP"
  type        = string
  default     = ""
}

variable "ldap_bindpass" {
  description = "Password for the bind DN"
  type        = string
  default     = ""
  sensitive   = true
}

variable "ldap_userdn" {
  description = "Base DN under which users are located"
  type        = string
  default     = ""
}

variable "ldap_userattr" {
  description = "Attribute used for username"
  type        = string
  default     = "sAMAccountName"
}

variable "ldap_groupdn" {
  description = "Base DN under which groups are located"
  type        = string
  default     = ""
}

variable "ldap_groupfilter" {
  description = "Go template used to filter groups a user belongs to"
  type        = string
  default     = "(&(objectClass=group)(member:1.2.840.113556.1.4.1941:={{.UserDN}}))"
}

variable "ldap_groupattr" {
  description = "Attribute that holds the group name"
  type        = string
  default     = "cn"
}

# -----------------------------------------------------------------------------
# OIDC (Okta) settings
# -----------------------------------------------------------------------------

variable "oidc_discovery_url" {
  description = "OIDC discovery URL"
  type        = string
  default     = ""
}

variable "oidc_client_id" {
  description = "OIDC client ID from Okta application"
  type        = string
  default     = ""
}

variable "oidc_client_secret" {
  description = "OIDC client secret from Okta application"
  type        = string
  default     = ""
  sensitive   = true
}

variable "oidc_bound_audiences" {
  description = "Bound audiences for the OIDC role"
  type        = list(string)
  default     = []
}

variable "oidc_default_role" {
  description = "Default OIDC role name"
  type        = string
  default     = "default"
}

# -----------------------------------------------------------------------------
# Audit
# -----------------------------------------------------------------------------

variable "enable_file_audit" {
  description = "Enable a basic file audit device"
  type        = bool
  default     = true
}

variable "audit_file_path" {
  description = "Path on the Vault server for the file audit device"
  type        = string
  default     = "/var/log/vault/audit.log"
}
