# New Relic on AWS – secrets + IAM for infrastructure agent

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
  default = "citadel-newrelic"
}

variable "tags" {
  type    = map(string)
  default = {}
}

resource "aws_secretsmanager_secret" "license_key" {
  name                    = "${var.project_name}/license-key"
  recovery_window_in_days = 7
  tags                    = var.tags
}

resource "aws_iam_role" "infra_agent" {
  name = "${var.project_name}-infra-agent"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action = "sts:AssumeRole"
    }]
  })

  tags = var.tags
}

resource "aws_iam_role_policy" "infra_agent" {
  name = "nr-infra-agent"
  role = aws_iam_role.infra_agent.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue",
          "cloudwatch:GetMetricStatistics",
          "cloudwatch:ListMetrics",
          "cloudwatch:GetMetricData",
          "ec2:Describe*",
          "tag:GetResources"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "infra_agent" {
  name = "${var.project_name}-infra-agent"
  role = aws_iam_role.infra_agent.name
}

output "license_key_secret_arn" {
  value = aws_secretsmanager_secret.license_key.arn
}

output "infra_agent_instance_profile" {
  value = aws_iam_instance_profile.infra_agent.name
}
