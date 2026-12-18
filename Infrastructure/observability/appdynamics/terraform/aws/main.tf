# AppDynamics on AWS – IAM + secret skeleton for Machine / Cluster agents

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
  default = "citadel-appd"
}

variable "tags" {
  type    = map(string)
  default = {}
}

resource "aws_iam_role" "appd_agent" {
  name = "${var.project_name}-agent"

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

resource "aws_iam_role_policy" "appd_agent" {
  name = "appd-agent-runtime"
  role = aws_iam_role.appd_agent.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue",
          "ssm:GetParameter",
          "ssm:GetParameters"
        ]
        Resource = [
          "arn:aws:secretsmanager:*:*:secret:${var.project_name}/*",
          "arn:aws:ssm:*:*:parameter/${var.project_name}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "ec2:DescribeInstances",
          "ec2:DescribeTags",
          "cloudwatch:PutMetricData"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "appd_agent" {
  name = "${var.project_name}-agent"
  role = aws_iam_role.appd_agent.name
}

resource "aws_secretsmanager_secret" "controller" {
  name                    = "${var.project_name}/controller-credentials"
  recovery_window_in_days = 7
  tags                    = var.tags
}

output "instance_profile_name" {
  value = aws_iam_instance_profile.appd_agent.name
}

output "controller_secret_arn" {
  value = aws_secretsmanager_secret.controller.arn
}
