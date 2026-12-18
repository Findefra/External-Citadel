# CI/CD for Salesforce – implementation references & field notes

## Patterns that survive production

1. **PR validation** – check-only deploy to a validation sandbox; fail on test/component errors.
2. **Env-specific config** – don’t overwrite Named Credentials from UAT into prod; use Custom Metadata / per-env config.
3. **Test strategy** – RunLocalTests on every PR does not scale; critical suite on PR, fuller suite nightly.
4. **Destructive changes** – separate lane, dual review; never mix add+delete in a panic hotfix.
5. **Packaging when ready** – unlocked packages by domain; profiles are merge hell—prefer Permission Set Groups over time.

## Topics to implement from (search current Salesforce docs)

| Topic | Why |
|-------|-----|
| Salesforce CLI (`sf`) Command Reference | Deploy/retrieve flags in pipelines |
| Metadata API – Deploying and Retrieving | checkOnly, test levels, dependencies |
| Second-Generation / Unlocked Packages | Modularity when the org is ready |
| Apex Testing Best Practices | Stop empty coverage tests blocking releases |
| DevOps Center | Know if NextEra uses it |
| Setup Audit Trail | CAB and incident evidence |

## Pipeline shape

```text
Checkout → JWT auth (validation SB) → sf project deploy --dry-run → publish results
→ CAB/approval → JWT auth (prod) → deploy → smoke → tag + attach Job Id to ticket
```

## Azure DevOps / GitHub Actions notes

- Prefer OIDC/JWT; rotate certs on a calendar
- Hosted agents need path to `*.salesforce.com` (proxies break deploys)
- Environment approval gates should mirror CAB
- Store deploy JSON reports with the release ticket

## Do not repeat

- Prod passwords in CI “temporarily”
- One giant force-app with no ownership
- Untracked local deploys to shared UAT
- Treating Flow-only changes as “not code”

Auth misconfiguration is half of Salesforce CI failures—verify the CI user’s API Enabled, permission sets, and IP ranges first.
