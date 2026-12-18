# New Relic – Architecture & Implementation Guide

## When New Relic fits

New Relic works well for teams that want a **unified telemetry platform** (metrics, logs, traces, browser, mobile) with a strong query language (NRQL) and solid **OpenTelemetry** support. Good default for cloud-native and multi-language microservices.

## Reference architecture

### AWS

| Workload | Pattern |
|----------|---------|
| EC2 | Infrastructure agent + language APM agents |
| EKS | nri-bundle Helm chart (Kubernetes integration) |
| ECS | Infrastructure agent as daemon or sidecar; APM in app containers |
| Lambda | New Relic Lambda layer / OTel extension |
| CloudWatch Logs | Kinesis Firehose → New Relic, or Lambda forwarder |

### Azure

| Workload | Pattern |
|----------|---------|
| VMs | Infrastructure agent (script/extension) |
| AKS | nri-bundle + Workload Identity for Azure integrations |
| App Service | New Relic site extension / agent in app |
| Azure Monitor | Partner integration or Event Hub forward path |

## OpenTelemetry strategy

Prefer OTLP export to New Relic when you want portable instrumentation. Keep consistent resource attributes: `service.name`, `deployment.environment`, `service.version`.

## Terraform in this folder

- `terraform/aws/` – license key secret, IAM for infra agent
- `terraform/azure/` – Managed Identity + Key Vault for ingest license key

## Operational checklist

1. Split **ingest license keys** per environment when possible.
2. Use drop rules / data partitioning to control high-cardinality logs and custom events.
3. Align alert priority with NRQL-based SLOs.
4. Enable change tracking (deploy markers) from CI for faster RCA.
5. Review usage UI monthly; right-size log retention and metric rules.

## Security notes

- License keys grant write ingest – treat as production secrets.
- Restrict agent hosts’ egress if required; use regional endpoints.
