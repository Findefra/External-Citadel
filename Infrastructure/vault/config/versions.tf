terraform {
  required_version = ">= 1.5.0"

  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "~> 4.0"
    }
  }

  # Uncomment and configure for remote state in real use
  # backend "s3" {
  #   bucket = "your-terraform-state-bucket"
  #   key    = "vault-poc/config/terraform.tfstate"
  #   region = "us-east-1"
  # }
}
