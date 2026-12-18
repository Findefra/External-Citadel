# Useful scripts – Salesforce DevOps

Prefer modern **`sf` CLI**. Assume `sfdx-project.json` and authenticated orgs.

## Auth

```bash
sf org login web --alias full01 --instance-url https://test.salesforce.com
sf config set target-org full01

sf org login jwt \
  --client-id "$SF_CLIENT_ID" \
  --jwt-key-file ./server.key \
  --username "$SF_CI_USER" \
  --alias ci-prod \
  --instance-url https://login.salesforce.com
```

## Deploy / validate

```bash
# PR validation (check-only)
sf project deploy start \
  --source-dir force-app \
  --target-org full01 \
  --dry-run \
  --wait 60 \
  --test-level RunLocalTests

# Subset + specified tests
sf project deploy start \
  --metadata ApexClass:MyClass,ApexClass:MyClassTest \
  --target-org full01 \
  --test-level RunSpecifiedTests \
  --tests MyClassTest

sf project deploy report --job-id 0Af... --target-org full01
```

**Nuance:** RunLocalTests on a large Full sandbox can time out. Enterprise teams often use RunSpecifiedTests with a maintained list.

## Retrieve

```bash
sf project retrieve start --metadata CustomObject:Account --target-org full01
sf project retrieve start --manifest manifest/package.xml --target-org full01
sf org list --all
```

## Apex / data (careful in prod)

```bash
sf apex run --file scripts/anon.apex --target-org full01
sf apex run test --class-names MyClassTest --result-format human --code-coverage --wait 30 --target-org full01
sf data query --query "SELECT Id, Name FROM Account LIMIT 5" --target-org full01
```

## Destructive

```bash
sf project deploy start \
  --manifest manifest/package.xml \
  --post-destructive-changes manifest/destructiveChanges.xml \
  --target-org full01 \
  --dry-run
```

Grep the repo for field references before destructive deploys.

## Health

```bash
sf limits api display --target-org full01
sf org display --target-org full01 --verbose
```

See `validate-pr.sh` for a PR-style validate wrapper.
