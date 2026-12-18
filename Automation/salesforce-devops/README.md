# Salesforce DevOps Engineer – NextEra (Citadel Path)

**Audience:** Someone stepping into Salesforce DevOps at a large regulated utility (NextEra Energy / NextEra Energy Resources style org).
**Tone:** What actually matters in the first 90 days—not certification bingo.

---

## What this role really is

You are not “the person who clicks Deploy” and you are not a pure Apex developer. You own the **path from merge to production** for a platform that business users live in all day, under change-control and audit expectations that feel closer to OT than a typical SaaS startup.

At a utility-scale Salesforce shop you will typically see:

- Multiple production orgs or a primary org with heavy Experience Cloud / partner portals
- Long-lived sandboxes (Partial + Full) that drift unless you fight for source of truth
- A mix of **Salesforce CLI (`sf`)**, Metadata API, sometimes Copado / Gearset / Flosum / custom Azure DevOps or GitHub Actions
- Integrations to SAP, CIS/billing, GIS, identity (Entra ID / Okta), MuleSoft or Boomi, and internal APIs
- CAB / ITSM gates (ServiceNow) before prod
- Profiles and Permission Sets that have grown for a decade—never “just change the profile”

Your job is to make releases **boring**, rollbacks **possible**, and incidents **explainable**.

---

## Role path (how to stay valuable)

| Horizon | Focus |
|---------|--------|
| **0–90 days** | Map orgs, pipelines, secrets, who can break prod, and the real promotion path |
| **3–12 months** | Own CI validation, packaging strategy, env parity, deployment windows |
| **Year 2+** | Platform architecture partner: modularity, deploy observability, reduce heroics |

Hard lesson: people who burn out treat every fire as an Apex problem. People who last treat every fire as a **process + evidence** problem first.

---

## What’s in this folder

| Path | Use |
|------|-----|
| [30-60-90-plan.md](./30-60-90-plan.md) | Orientation for NextEra-style enterprise SF |
| [scripts/](./scripts/) | CLI snippets you will actually run |
| [api-calls.md](./api-calls.md) | REST / Tooling calls for diagnosis and automation |
| [cicd-resources.md](./cicd-resources.md) | CI/CD patterns and implementation references |
| [incident-ticket-language.md](./incident-ticket-language.md) | Evidence and resolution language for tickets |
| [templates/](./templates/) | Release notes / CAB stub |

---

## Non-negotiables in regulated energy/utilities

1. **Never deploy on a guess.** Validate against a sandbox that matches prod shape as closely as politics allow.
2. **Source of truth is Git**—until someone proves the org was hotfixed. Then you reconcile, don’t pretend.
3. **Named credentials, connected apps, and remote site settings** break more “simple” releases than Apex.
4. **Integration users** fail at 2 a.m.; know which user each interface runs as before you’re on-call.
5. Write tickets like an auditor will read them in 18 months—because someone might.

Related: `Automation/incident-response/`, `Automation/devops-*-plan.md`.
