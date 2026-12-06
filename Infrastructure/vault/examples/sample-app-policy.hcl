# Reference policy that matches what Terraform generates for each slot.

path "secret/data/apps/app-01/*" {
  capabilities = ["read"]
}

path "secret/metadata/apps/app-01/*" {
  capabilities = ["read", "list"]
}
