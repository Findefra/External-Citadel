# -----------------------------------------------------------------------------
# 15 ApplicationSlots
# Each slot receives:
#   - A least-privilege policy scoped to secret/data/apps/<app-id>/*
#   - An AppRole bound to that policy
# -----------------------------------------------------------------------------

locals {
  # Convenience list if you ever need it
  app_ids = keys(var.app_slots)
}

# ----- Policies ---------------------------------------------------------------

resource "vault_policy" "app" {
  for_each = var.app_slots

  name = "policy-${each.key}"

  policy = <<-EOT
    # Read secrets for this application only
    path "${var.kv_mount_path}/data/apps/${each.key}/*" {
      capabilities = ["read"]
    }

    # Allow listing and reading metadata (needed by many tools and UIs)
    path "${var.kv_mount_path}/metadata/apps/${each.key}/*" {
      capabilities = ["read", "list"]
    }

    # Optional: uncomment if the application should be able to update its own secrets
    # path "${var.kv_mount_path}/data/apps/${each.key}/*" {
    #   capabilities = ["read", "create", "update"]
    # }
  EOT
}

# ----- AppRoles ---------------------------------------------------------------

resource "vault_approle_auth_backend_role" "app" {
  for_each = var.app_slots

  backend   = vault_auth_backend.approle.path
  role_name = "approle-${each.key}"

  token_policies = [vault_policy.app[each.key].name]

  token_ttl     = var.default_token_ttl
  token_max_ttl = var.default_token_max_ttl

  # Good defaults for machine identity
  token_num_uses = 0          # 0 = unlimited uses within TTL
  secret_id_ttl  = 0          # 0 = no forced expiry on secret_id (manage via wrapping)
  secret_id_num_uses = 0      # tighten later if you want single-use secret_ids by default

  # Optional hardening (uncomment / adjust as needed):
  # bind_secret_id                 = true
  # secret_id_bound_cidrs          = ["10.0.0.0/8"]
  # token_bound_cidrs              = ["10.0.0.0/8"]
}

# ----- Optional: seed an empty metadata marker so the path is visible ----------
# (KV v2 does not require this; it is purely for discoverability in the UI)

resource "vault_kv_secret_v2" "app_placeholder" {
  for_each = var.app_slots

  mount               = vault_mount.kvv2.path
  name                = "apps/${each.key}/.placeholder"
  delete_all_versions = true

  data_json = jsonencode({
    description = each.value.description
    managed_by  = "terraform"
    slot        = each.key
  })
}
