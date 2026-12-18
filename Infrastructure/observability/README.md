# Observability Tools – Citadel Platform (External)

Public reference architecture and Terraform patterns for enterprise observability on **AWS** and **Azure**.

This path lives under `Infrastructure/observability/` in the External-Citadel monorepo.

## Vendors

| Tool | Strength | Typical fit |
|------|----------|-------------|
| [Dynatrace](./dynatrace/) | Full-stack auto-discovery, Davis AI, pure-path tracing | Large hybrid estates, strong APM + infra + UX in one platform |
| [AppDynamics](./appdynamics/) | Business transaction focus, Cisco ecosystem | App-centric orgs, business KPI correlation, Cisco-heavy networks |
| [New Relic](./newrelic/) | Unified telemetry, strong developer UX, flexible pricing models | Cloud-native / OpenTelemetry-first teams, full-stack in one NRQL world |
| [Datadog](./datadog/) | Breadth of integrations, logs + metrics + APM + security | Multi-cloud ops teams that want one pane for infra, apps, and security signals |

## Design principles (15 years of production lessons)

1. **Instrument once, route many** – Prefer OpenTelemetry (OTLP) or vendor agents that can dual-ship when you are evaluating or migrating.
2. **Separate control plane from data plane** – SaaS backends for analytics; agents/sidecars/daemonsets close to workloads.
3. **Least privilege always** – Agents need narrow IAM/Managed Identity scopes (describe + limited write for tags/metadata, not broad admin).
4. **Cardinality discipline** – High-cardinality tags (user IDs, request IDs as labels) will burn budget and slow queries. Design tag taxonomy up front.
5. **Correlate, don’t just collect** – Metrics without traces/logs context become noise. Standardize `service`, `env`, `version`, `team` tags across all tools.
6. **Multi-account / multi-subscription** – Use central “observability” accounts/subscriptions for backends and cross-account roles for agents where the vendor supports it.

## Recommended layout per vendor

```text
Infrastructure/observability/<vendor>/
  README.md                 # Architecture, when to use, AWS + Azure patterns
  terraform/
    aws/                    # IAM, EC2/ECS/EKS agent install patterns
    azure/                  # Managed Identity, VM extensions, AKS patterns
```

## Cross-cutting AWS patterns

- **EC2**: SSM + user-data or Image Builder component for agent install; instance profile with minimal permissions.
- **ECS/Fargate**: Sidecar or daemon scheduling; secrets from Secrets Manager / SSM Parameter Store.
- **EKS**: DaemonSet (node metrics) + Deployment/sidecar (APM); IRSA for cloud integrations.
- **Serverless**: Lambda layers / extensions; CloudWatch metric streams or vendor forwarders where applicable.

## Cross-cutting Azure patterns

- **VMs**: Azure Monitor Agent is not a substitute for APM agents; use VM extensions or Arc-enabled machines for Dynatrace/Datadog/etc.
- **AKS**: DaemonSets + sidecars; Workload Identity for Azure resource metrics.
- **App Service / Functions**: Site extensions, application settings for connection keys, or OpenTelemetry exporters.
- **Centralization**: Log Analytics remains useful as a landing zone even when a commercial APM is primary.

## Choosing a primary platform

| Requirement | Lean toward |
|-------------|-------------|
| Auto-discovery + topology with minimal config | Dynatrace |
| Business transaction / revenue impact views | AppDynamics |
| Developer self-service + flexible query language | New Relic |
| Broad infra + security + logs in one product | Datadog |
| OpenTelemetry-first, avoid lock-in | New Relic or Datadog (both strong OTel) + keep OTLP option |

These folders are **reference implementations**, not licensed product deployments. You still need vendor licenses, API tokens, and environment-specific values.

## Related Citadel paths

- `Infrastructure/aws/` – AWS samples
- `Infrastructure/azure/` – Azure samples
- `Infrastructure/kubernetes/` – K8s workload patterns
- `Infrastructure/vault/` – secrets for agent tokens
