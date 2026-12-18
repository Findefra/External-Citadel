# Minimal AWS helpers for Prometheus on EKS (IRSA-ready role skeleton)
# Deploy the stack with Helm (see ../helm/values-eks.yaml).

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

variable "project_name" {
  type    = string
  default = "citadel-prom"
}

variable "oidc_provider_arn" {
  description = "EKS OIDC provider ARN for IRSA"
  type        = string
  default     = ""
}

variable "oidc_provider_url" {
  description = "EKS OIDC issuer URL without https://"
  type        = string
  default     = ""
}

variable "namespace" {
  type    = string
  default = "monitoring"
}

variable "service_account" {
  type    = string
  default = "kube-prometheus-stack-prometheus"
}

variable "tags" {
  type    = map(string)
  default = {}
}

resource "aws_iam_role" "prometheus" {
  count = var.oidc_provider_arn != "" ? 1 : 0
  name  = "${var.project_name}-prometheus"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Federated = var.oidc_provider_arn
      }
      Action = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "${var.oidc_provider_url}:sub" = "system:serviceaccount:${var.namespace}:${var.service_account}"
          "${var.oidc_provider_url}:aud" = "sts.amazonaws.com"
        }
      }
    }]
  })

  tags = var.tags
}

resource "aws_iam_role_policy" "prometheus_s3_optional" {
  count = var.oidc_provider_arn != "" ? 1 : 0
  name  = "thanos-s3-optional"
  role  = aws_iam_role.prometheus[0].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "s3:ListBucket",
        "s3:GetObject",
        "s3:PutObject"
      ]
      Resource = [
        "arn:aws:s3:::${var.project_name}-metrics/*",
        "arn:aws:s3:::${var.project_name}-metrics"
      ]
    }]
  })
}

output "prometheus_irsa_role_arn" {
  value = try(aws_iam_role.prometheus[0].arn, null)
}
