# Prometheus + Grafana – Citadel Observability Stack

Open-source metrics, alerting, and dashboards for AWS EKS (and portable to AKS). Complements commercial APM (Dynatrace, Datadog, New Relic, AppDynamics)—use as the **cluster-native metrics plane** or as a cost-controlled primary for infrastructure metrics.

## When this stack fits

- You need Prometheus-compatible metrics, recording rules, and Alertmanager on EKS.
- You want Grafana dashboards without sending all infra metrics to a SaaS APM.
- You are dual-running OTel/Prometheus alongside a commercial agent during migration.

## Reference architecture (EKS)

```text
  EKS Cluster
  kube-state-metrics + node-exporter + app /metrics
            |
            v
     Prometheus (HA / Thanos optional)
            |
     Grafana  +  Alertmanager → PagerDuty/Slack
```

## Deploy with Helm (recommended)

```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

helm upgrade --install kube-prometheus-stack prometheus-community/kube-prometheus-stack \
  --namespace monitoring --create-namespace \
  -f helm/values-eks.yaml
```

See `helm/values-eks.yaml` for production-oriented defaults (retention, storage, resource requests, Grafana ingress placeholders).

## AWS notes

- **Storage**: Use gp3 StorageClass for Prometheus PVC; size for retention × scrape volume.
- **IRSA**: If scraping CloudWatch or exporting to S3 (Thanos), attach IRSA roles to the Prometheus service account.
- **Ingress**: Front Grafana with ALB Ingress Controller + Cognito/OIDC or internal-only NLB.
- **Thanos** (optional): Long-term storage in S3 when retention exceeds local disk budget.

## Azure notes

- Same Helm chart on AKS; use Azure Disk CSI for PVCs.
- Workload Identity for Azure Monitor remote_write if needed.
- Front Grafana with App Gateway / AGIC + Entra ID.

## Relationship to commercial APM

| Concern | Prometheus/Grafana | Dynatrace / Datadog / NR / AppD |
|---------|--------------------|----------------------------------|
| Cluster CPU/mem/disk | Excellent | Good |
| App code-level traces | Limited (needs OTel/Tempo) | Excellent |
| Auto topology / AI RCA | Weak | Strong |
| Cost at high cardinality | You own the cluster | License/ingest driven |

Many teams run **Prometheus for k8s/infra** and a **commercial tool for APM/RUM**.

## Terraform

`terraform/aws/` provides a minimal IRSA skeleton when Prometheus needs AWS API or S3 access. Prefer Helm for the stack itself.

## Operational checklist

1. Set retention and PVC size from day one (default 15d is a starting point).
2. Protect Grafana admin password; force SSO in production.
3. Version-control dashboard JSON or use Grafana dashboard providers.
4. Alertmanager routes: critical → PagerDuty; warning → Slack.
5. NetworkPolicies: restrict who can scrape internal `/metrics`.
