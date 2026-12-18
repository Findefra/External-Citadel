# Observability Tools – Citadel Platform (External)

Public reference architecture and Terraform patterns for enterprise observability on **AWS** and **Azure**.

This path lives under `Infrastructure/observability/` in the External-Citadel monorepo.

## Vendors & stacks

| Tool | Strength | Typical fit |
|------|----------|-------------|
| [Dynatrace](./dynatrace/) | Full-stack auto-discovery, Davis AI, pure-path tracing | Large hybrid estates |
| [AppDynamics](./appdynamics/) | Business transaction focus, Cisco ecosystem | App-centric / business KPI correlation |
| [New Relic](./newrelic/) | Unified telemetry, NRQL, strong OTel | Cloud-native microservices |
| [Datadog](./datadog/) | Breadth: infra + APM + logs + security | Multi-cloud platform teams |
| [Prometheus + Grafana](./prometheus-grafana/) | Open-source metrics, Alertmanager, dashboards | Cluster-native metrics plane |

## Design principles

1. **Instrument once, route many** – Prefer OpenTelemetry (OTLP) when evaluating or migrating.
2. **Separate control plane from data plane** – SaaS backends; agents/sidecars close to workloads.
3. **Least privilege** – Narrow IAM / Managed Identity for agents.
4. **Cardinality discipline** – Design tag taxonomy up front (`service`, `env`, `version`, `team`).
5. **Correlate, don’t just collect** – Metrics + traces + logs together.
6. **Multi-account / multi-subscription** – Central observability account where supported.

## Layout per vendor

```text
Infrastructure/observability/<vendor>/
  README.md
  terraform/aws|azure/     # IAM, secrets, MI, IRSA
  helm/values-eks.yaml     # EKS Helm / Operator values
  imagebuilder/*.yaml      # EC2 Image Builder agent bake-in components
```

## Cross-cutting patterns

**AWS**
- EC2: Image Builder components + instance profiles
- EKS: Helm values per vendor; kube-prometheus-stack for cluster metrics
- ECS/Lambda: sidecars, layers, Forwarders as documented per vendor

**Azure**
- VMs: extensions / Arc; same agents as Linux components target
- AKS: same Helm charts + Workload Identity; Azure Disk for Prometheus PVCs

## Choosing a primary

| Need | Lean toward |
|------|-------------|
| Auto topology + AI RCA | Dynatrace |
| Business transactions | AppDynamics |
| Developer NRQL / OTel | New Relic |
| Broad integrations + security | Datadog |
| Open-source k8s metrics | Prometheus + Grafana |

Compose Image Builder components with pipelines under `Automation/aws/cicd/`.

Related: `Infrastructure/kubernetes/`, `Infrastructure/vault/`, `Infrastructure/aws|azure/`.
