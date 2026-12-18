# Dynatrace on AWS – reference Terraform
# IAM role for ActiveGate / cloud integration + secret for OneAgent token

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
  default = "citadel-dynatrace"
}

variable "tags" {
  type    = map(string)
  default = {}
}

data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

resource "aws_iam_role" "dynatrace_monitoring" {
  name = "${var.project_name}-monitoring"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action = "sts:AssumeRole"
    }]
  })

  tags = merge(var.tags, { Name = "${var.project_name}-monitoring" })
}

resource "aws_iam_role_policy" "dynatrace_monitoring" {
  name = "dynatrace-aws-read"
  role = aws_iam_role.dynatrace_monitoring.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "CloudWatchAndEC2Read"
        Effect = "Allow"
        Action = [
          "cloudwatch:GetMetricData",
          "cloudwatch:ListMetrics",
          "cloudwatch:GetMetricStatistics",
          "ec2:Describe*",
          "ecs:Describe*",
          "ecs:List*",
          "eks:Describe*",
          "eks:List*",
          "elasticloadbalancing:Describe*",
          "autoscaling:Describe*",
          "rds:Describe*",
          "tag:GetResources"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "dynatrace_monitoring" {
  name = "${var.project_name}-monitoring"
  role = aws_iam_role.dynatrace_monitoring.name
}

resource "aws_secretsmanager_secret" "oneagent" {
  name                    = "${var.project_name}/oneagent"
  recovery_window_in_days = 7
  tags                    = var.tags
}

output "monitoring_instance_profile_name" {
  value = aws_iam_instance_profile.dynatrace_monitoring.name
}

output "oneagent_secret_arn" {
  value = aws_secretsmanager_secret.oneagent.arn
}

output "notes" {
  value = <<-EOT
    Next steps:
    1. Store Dynatrace PaaS/installer token in the secret ARN above.
    2. For EKS, install Dynatrace Operator via Helm.
    3. For private VPCs, deploy ActiveGate on EC2 using the instance profile.
    4. Restrict the IAM policy to the exact services you monitor.
  EOT
}
