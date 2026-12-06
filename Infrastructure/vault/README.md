# Vault Production PoC — Terraform Starter

Starter Terraform configuration for a HashiCorp Vault production-shaped PoC.

## What This Provides

- KV v2 secrets engine at `secret/`
- AppRole auth method
- **15 application slots** (`app-01` … `app-15`), each with:
  - Dedicated policy (least-privilege read on its path)
  - Dedicated AppRole bound to that policy
- Soft-prepared stubs for:
  - Active Directory (LDAP auth method)
  - Okta (OIDC auth method)
- Basic audit device example
- Clean variables and outputs

## Prerequisites

1. A running Vault cluster (dev mode is fine for first tests; HA cluster for real PoC).
2. A token with sufficient privileges (root or a highly privileged token for bootstrap).
3. Terraform >= 1.5
4. Vault provider ~> 4.0

## Quick Start

```bash
cd config

export VAULT_ADDR="https://vault.example.com:8200"   # or http://127.0.0.1:8200 for dev
export VAULT_TOKEN="hvs.your-token-here"

cp terraform.tfvars.example terraform.tfvars
# edit terraform.tfvars as needed

terraform init
terraform plan
terraform apply
```

## Enabling Human Auth (AD or Okta)

Both LDAP and OIDC resources are present but controlled by feature flags:

```hcl
enable_ldap_auth = true   # Active Directory
enable_oidc_auth = false  # Okta
```

Fill in the corresponding variables (bind DN, URL, Okta client ID/secret, etc.) before enabling.

## Application Slot Usage

After apply, each slot has:

| Item              | Example value                          |
|-------------------|----------------------------------------|
| Policy            | `policy-app-01`                        |
| AppRole name      | `approle-app-01`                       |
| KV path           | `secret/data/apps/app-01/*`            |
| Role ID output    | See `terraform output approle_role_ids`|

To give an application team access:

```bash
# Get role_id (non-sensitive)
terraform output -json approle_role_ids | jq -r '.["app-01"]'

# Generate a wrapped secret_id (one-time, short TTL) — do this out-of-band or via a controlled process
vault write -f -wrap-ttl=5m auth/approle/role/approle-app-01/secret-id
```

## Directory Layout

```
vault-poc-terraform/
├── README.md
├── config/
│   ├── versions.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── main.tf          # KV mount + audit
│   ├── auth.tf          # AppRole + LDAP + OIDC stubs
│   ├── apps.tf          # 15 slots (policies + AppRoles)
│   ├── outputs.tf
│   └── terraform.tfvars.example
└── examples/
    └── sample-app-policy.hcl   # reference policy
```

## Important Notes

- This configuration manages **Vault configuration**, not the Vault server nodes themselves.
- Root / privileged token should only be used for initial bootstrap. Afterwards prefer a dedicated Terraform AppRole or cloud auth.
- Review and tighten TTLs, token policies, and network exposure before any production use.
- The 15 slots are intentionally identical in shape so you can later differentiate individual apps (write access, custom TTLs, etc.) by extending the `app_slots` map.
