provider "vault" {
  # address and token are typically supplied via environment variables:
  #   VAULT_ADDR
  #   VAULT_TOKEN
  #
  # You can also set them explicitly (not recommended for secrets):
  # address = var.vault_address
  # token   = var.vault_token

  # For TLS environments with private CA you may need:
  # skip_tls_verify = false
  # ca_cert_file    = "/path/to/ca.pem"
}
