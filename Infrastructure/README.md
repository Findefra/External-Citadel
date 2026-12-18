# Infrastructure (Public Samples)

```
Infrastructure/
├── aws/
│   └── samples/
├── azure/
│   └── samples/          # NSG auditor, storage hardening
├── gcp/                  # skeleton / roadmap
├── kubernetes/
│   └── samples/          # Deployment, HPA, StatefulSet
├── vault/                # Vault config samples
└── observability/        # Dynatrace, AppDynamics, New Relic, Datadog
    ├── dynatrace/
    ├── appdynamics/
    ├── newrelic/
    └── datadog/
```

Each observability vendor folder includes architecture guidance for AWS/Azure and starter Terraform (IAM, Managed Identity, secrets).

Production landing zones and private clusters live in **Internal-Citadel**.
