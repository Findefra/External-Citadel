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
└── observability/
    ├── dynatrace/        # README, terraform, helm, imagebuilder
    ├── appdynamics/
    ├── newrelic/
    ├── datadog/
    └── prometheus-grafana/  # kube-prometheus-stack values + IRSA skeleton
```

Observability folders include architecture guidance, Terraform (IAM/MI/secrets), **EKS Helm values**, and **EC2 Image Builder components** for agent bake-in.

Production landing zones and private clusters live in **Internal-Citadel**.
