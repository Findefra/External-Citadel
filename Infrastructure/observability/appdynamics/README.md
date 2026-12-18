# AppDynamics – Architecture & Implementation Guide

## When AppDynamics fits

AppDynamics is strongest when **business transactions** and application performance are the primary concern, especially in organizations invested in the Cisco observability/networking stack. Excellent for mapping user journeys to backend tiers and databases.

## Reference architecture

### AWS

| Workload | Pattern |
|----------|---------|
| Java / .NET on EC2 | App Agent in app process + Machine Agent for host metrics |
| EKS | Cluster Agent + Auto-Instrumentation (or init containers) |
| ECS | Sidecar Machine Agent; app agents in task definition |
| Database | Database Agent with read-only DB user |

### Azure

| Workload | Pattern |
|----------|---------|
| App Service | AppDynamics extension where supported |
| AKS | Cluster Agent + language agents via operator/init |
| VMs | Machine Agent + language-specific app agents |
| Azure SQL | Database Agent with least-privilege login |

## Business transaction design

- Name BTs from **business language** (Checkout, Search, Quote), not only URL paths.
- Exclude health checks and static assets early to protect license units.
- Align BT naming with SLOs used by product and SRE teams.

## Terraform in this folder

- `terraform/aws/` – IAM for Machine/Cluster agents, Secrets Manager for controller access key
- `terraform/azure/` – Managed Identity + Key Vault patterns for controller credentials

## Operational checklist

1. Controller sizing (SaaS vs on-prem) and HA for on-prem Events Service.
2. Agent version compatibility matrix per language runtime.
3. Analytics license impact before enabling full transaction analytics.
4. Integrate Health Rules with existing incident tooling.
5. Network allow-list from agents to Controller (443).

## Security notes

- Controller access keys are high-value secrets – rotate and store in Vault / Secrets Manager / Key Vault.
- Database Agent credentials should be read-only and limited to monitoring views.
