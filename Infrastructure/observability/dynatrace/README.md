# Dynatrace – Architecture & Implementation Guide

## When Dynatrace fits

Dynatrace excels when you need **automatic dependency mapping**, **code-level pure paths**, and **AI-assisted root cause** (Davis) across hybrid environments with relatively low manual instrumentation. Strong for large enterprises standardizing on one full-stack platform.

## Reference architecture

### AWS

```text
                    ┌─────────────────────────┐
                    │   Dynatrace SaaS /      │
                    │   Managed Cluster       │
                    └───────────▲─────────────┘
                                │ HTTPS (OneAgent / ActiveGate)
         ┌──────────────────────┼──────────────────────┐
         │                      │                      │
   ┌─────┴─────┐          ┌─────┴─────┐          ┌─────┴─────┐
   │ EC2 ASG   │          │ ECS/EKS   │          │ Lambda    │
   │ OneAgent  │          │ OneAgent  │          │ Extension │
   │ (host)    │          │ / Operator│          │ / Layer   │
   └───────────┘          └───────────┘          └───────────┘
         │                      │
         └──────────┬───────────┘
                    │ Optional ActiveGate (private link / proxy)
              ┌─────┴─────┐
              │ ActiveGate│  (EC2 or container) in private subnets
              └───────────┘
```

**Patterns**

| Workload | Pattern |
|----------|---------|
| EC2 | OneAgent via SSM document, user-data, or Image Builder component |
| EKS | Dynatrace Operator (preferred) – deploys OneAgent + CSI driver |
| ECS | OneAgent sidecar or EC2-backed daemon |
| Lambda | Dynatrace AWS Lambda layer / extension |
| CloudWatch metrics | Metric streams or ActiveGate AWS integration (IAM role) |

**ActiveGate** is recommended when agents cannot reach SaaS directly (strict egress, private-only VPCs).

### Azure

| Workload | Pattern |
|----------|---------|
| Azure VM / Arc | OneAgent VM extension or scripted install |
| AKS | Dynatrace Operator + Azure Workload Identity for cloud metrics |
| App Service | Dynatrace site extension / application settings |
| Azure Monitor | Optional ActiveGate for Azure Monitor integration |

## Security notes

- Store environment ID and PaaS tokens in **AWS Secrets Manager** or **Azure Key Vault**.
- OneAgent needs host-level privileges; plan for that in hardened images.
- Prefer agents → ActiveGate → Dynatrace when policy forbids direct internet from every host.

## Terraform in this folder

- `terraform/aws/` – IAM for ActiveGate / cloud integration, secret for OneAgent token
- `terraform/azure/` – Managed Identity patterns, AKS/VM notes

## Operational checklist

1. Define management zones and tagging rules early (`Environment`, `Application`, `Team`).
2. Cap log ingestion and custom metrics before go-live.
3. Validate OneAgent version channels against change windows.
4. Integrate problem notifications into PagerDuty / ServiceNow / Teams.
5. Review host units / DPS consumption monthly against license.
