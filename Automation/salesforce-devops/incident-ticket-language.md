# Incident ticket language – Salesforce DevOps

Auditors and next-shift engineers need **facts**, not heroics. Timestamps labeled (prefer ET or UTC consistently).

---

## 1. Acknowledgment

```text
Acknowledged [SEV-x] – Salesforce [symptom].
Impact: [users/region/process] – [volume if known].
Bridge: [link]. Owner: [name]. Next update by [time].
```

Example:

```text
Acknowledged SEV-2 – Case creation failing in Service Console for Electric Residential queue.
Impact: CSR team (~40 users), Florida; ~15 failed creates in last 20 minutes.
Bridge: [Teams link]. Owner: J. Smith (SF DevOps). Next update by 14:30 ET.
```

---

## 2. Evidence gathered

```text
Evidence:
- [HH:MM TZ] User error text: "[exact message]".
- [HH:MM] Setup Audit Trail: no Profile/Permission Set changes in prior 2h.
- [HH:MM] Last prod deploy Job Id [0Af...] at [time] by [pipeline/user]; components: [list].
- [HH:MM] Integration user [name]: [OK/locked/API limit].
- [HH:MM] Flow fault: [API name] at element [X]; message: "[...]".
- [HH:MM] Middleware correlation id [id]: [timeout/5xx/mapping].
- Ruled out: SSO (login OK), My Domain reachability (OK).
```

“Users cannot work” is not evidence. Exact API/Flow error text is.

---

## 3. Hypothesis

```text
Hypothesis: [one sentence].
Next actions: [1–3 steps]. ETA next update: [time].
```

---

## 4. Mitigation

```text
Mitigation applied [HH:MM TZ]:
- Action: [disabled Flow version / restored Permission Set / flag].
- Scope: [org-wide / subset].
- Residual risk: [what still broken].
- Monitoring: [what we watch].
```

---

## 5. Resolution

```text
Resolved [HH:MM TZ].
Root cause: [plain language + technical detail].
Fix: [deploy Job Id / manual step / data repair ticket].
Validation: [smoke tests and who ran them].
Follow-ups: [permanent fix, tests to add, CAB process, PIR date].
```

Example:

```text
Resolved 15:42 ET.
Root cause: Validation rule Case_Require_Service_Point__c deployed via manual change set at 13:12 ET without matching UI; CSR page did not collect Service_Point__c.
Fix: Pipeline deploy Job Id 0AfXXXX – Lightning page + layout updates; rule retained per business.
Validation: CSR lead created 3 Cases (Ids 500...); integration user create OK.
Follow-ups: (1) No manual change sets to prod without CAB (2) UI check on release checklist (3) PIR 2026-12-20.
```

---

## 6. Do / Don’t

| Do | Don’t |
|----|-------|
| Exact errors, Job Ids, record Ids | “Salesforce is down” |
| Separate impact / cause / fix | Blame individuals in the ticket |
| Note Git ≠ prod when true | Quiet hotfixes with no retrieve |
| Link pipeline runs | Paste secrets or session ids |

## CAB one-liner

```text
SF incident [INC###]: [symptom] caused by [cause]; mitigated by [action]; permanent fix [Job Id / story]; evidence in ticket and deploy reports.
```

## Symptom → first evidence

| Symptom | Grab first |
|---------|------------|
| Cannot log in | My Domain, IdP, Login History, IP ranges |
| Flow/button fails | Flow fault, debug log, Flow version activate time |
| Integration stuck | Named credential, integration user, middleware logs, API limits |
| After deploy | Job Id components, test results, smoke checklist |
