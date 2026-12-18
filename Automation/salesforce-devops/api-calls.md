# Useful API calls – Salesforce DevOps

```text
Authorization: Bearer <access_token>
Host: <instance>.my.salesforce.com
```

## Identity & limits

```http
GET /services/data/v61.0/limits
GET /services/oauth2/userinfo
```

API daily limits and streaming limits matter in integration-heavy utility orgs—check before bulk weekends.

## Tooling / deploy awareness

```http
GET /services/data/v61.0/tooling/query/?q=SELECT+Id,Status,StartDate,CompletedDate+FROM+DeployRequest+ORDER+BY+CreatedDate+DESC+LIMIT+10
```

Use Tooling queries for ApexTestResult and deploy outcomes when automating beyond the CLI.

## Setup Audit Trail (evidence)

```http
GET /services/data/v61.0/query/?q=SELECT+Action,CreatedDate,CreatedBy.Name,Display,Section+FROM+SetupAuditTrail+ORDER+BY+CreatedDate+DESC+LIMIT+50
```

After “someone changed a profile in prod,” this is evidence—not Slack lore.

## Custom error logs

Enterprise orgs often use `Integration_Log__c` / `Error_Log__c`—learn that schema on day one and query it during incidents.

## Composite for controlled data fixes (sandbox first)

```http
POST /services/data/v61.0/composite
POST /services/data/v61.0/composite/sobjects
```

Production data repair via API is still a change. Ticket it.

## OAuth / integration gotchas

- invalid_grant after cert or secret rotation
- IP restrictions on integration user profile: works on-office, fails from cloud agents

Document integration user, permission set group, and login IP ranges in your runbook.

```bash
curl -s -H "Authorization: Bearer $TOKEN" \
  "$INSTANCE/services/data/v61.0/limits" | jq .
```
