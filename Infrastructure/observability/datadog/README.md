# Datadog – Architecture & Implementation Guide

## When Datadog fits

Datadog is a strong choice when you need **breadth**: infrastructure metrics, APM, logs, RUM, synthetics, cloud security posture, and many out-of-the-box integrations in one product. Popular with platform/SRE teams running multi-cloud and container platforms.

## Reference architecture

### AWS

| Workload | Pattern |
|----------|---------|
| EC2 | Datadog Agent via SSM, user-data, or Image Builder |
| EKS | Helm `datadog/datadog` – node agent DaemonSet + cluster checks + APM |
| ECS | Daemon service (EC2) or sidecar (Fargate) |
| Lambda | Datadog Lambda extension + Forwarder for logs |
| CloudWatch | Metric Streams → Kinesis Firehose → Datadog |

### Azure

| Workload | Pattern |
|----------|---------|
| VMs | Datadog Agent + Azure integration (App registration / MI) |
| AKS | Helm chart with Azure Workload Identity |
| App Service | Datadog extension / language tracers |
| Azure Monitor | Datadog Azure integration for activity/metrics |

## Tagging standard (critical for cost & usability)

Enforce at agent or orchestration layer:

- `env:prod|stage|dev`
- `service:<name>`
- `version:<semver-or-sha>`
- `team:<owner>`

Avoid unbounded tags (user id, session id) on metrics.

## Terraform in this folder

- `terraform/aws/` – API key secret, IAM for agent + Forwarder
- `terraform/azure/` – MI patterns for Azure integration

## Operational checklist

1. Separate **API keys** (ingest) from **App keys** (management automation).
2. Enable CSPM / Cloud Security only where licensed and needed.
3. Use log exclusion filters and indexes intentionally.
4. Synthetics for critical user journeys; align with SLOs.
5. Monitor estimated usage before enabling high-volume pipelines.

## Security notes

- API keys are ingest credentials – rotate and scope per environment.
- Forwarder Lambda needs careful IAM (read only on intended log sources).
- Prefer private connectivity when agents must not use public egress.
