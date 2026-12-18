# Datadog on AWS – API key secret, agent instance profile, Forwarder-ready IAM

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
  default = "citadel-datadog"
}

variable "tags" {
  type    = map(string)
  default = {}
}

resource "aws_secretsmanager_secret" "api_key" {
  name                    = "${var.project_name}/api-key"
  recovery_window_in_days = 7
  tags                    = var.tags
}

resource "aws_iam_role" "datadog_agent" {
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

resource "aws_iam_role_policy" "datadog_agent" {
  name = "datadog-agent"
  role = aws_iam_role.datadog_agent.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue",
          "ec2:DescribeInstances",
          "ec2:DescribeTags",
          "ecs:Describe*",
          "ecs:List*",
          "cloudwatch:GetMetricData",
          "cloudwatch:ListMetrics",
          "tag:GetResources"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "datadog_agent" {
  name = "${var.project_name}-agent"
  role = aws_iam_role.datadog_agent.name
}

resource "aws_iam_role" "datadog_forwarder" {
  name = "${var.project_name}-forwarder"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
      Action = "sts:AssumeRole"
    }]
  })

  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "forwarder_basic" {
  role       = aws_iam_role.datadog_forwarder.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

output "api_key_secret_arn" {
  value = aws_secretsmanager_secret.api_key.arn
}

output "agent_instance_profile" {
  value = aws_iam_instance_profile.datadog_agent.name
}

output "forwarder_role_arn" {
  value = aws_iam_role.datadog_forwarder.arn
}

output "notes" {
  value = <<-EOT
    1. Store Datadog API key in the secret.
    2. Install agent (host or Helm) using DD_API_KEY from Secrets Manager.
    3. Deploy Datadog Forwarder; attach forwarder_role_arn.
    4. For Metric Streams, configure Firehose per Datadog AWS integration docs.
  EOT
}
