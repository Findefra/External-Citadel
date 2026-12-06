# -----------------------------------------------------------------------------
# KV v2 Secrets Engine
# -----------------------------------------------------------------------------

resource "vault_mount" "kvv2" {
  path        = var.kv_mount_path
  type        = "kv"
  options     = { version = "2" }
  description = "KV v2 secrets engine for application slots and shared secrets"
}

# -----------------------------------------------------------------------------
# Optional file audit device (PoC convenience)
# In production prefer a socket/syslog device that ships to SIEM.
# -----------------------------------------------------------------------------

resource "vault_audit" "file" {
  count = var.enable_file_audit ? 1 : 0

  type  = "file"
  path  = "file"
  local = false

  options = {
    file_path = var.audit_file_path
  }
}
